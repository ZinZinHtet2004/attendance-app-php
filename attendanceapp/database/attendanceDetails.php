<?php
$path =$_SERVER['DOCUMENT_ROOT'];
require_once $path."/attendanceapp/database/database.php";

class attendanceDetails{
    public function saveAttendance($dbo,$session,$course,$fac,$student,$ondate,$status){
        $rv=[-1];

        //changes one 
         // Extract year and month from ondate
         $year = date('Y', strtotime($ondate));
         $month = date('m', strtotime($ondate));

        $c= "insert into attendance_details 
        (faculty_id,course_id,session_id,student_id,on_date,status,year, month) values
        (:faculty_id,:course_id,:session_id,:student_id,:on_date,:status,:year, :month)";
        $s=$dbo->conn->prepare($c);
        try{
            $s->execute([
            ":faculty_id"=>$fac,
            ":course_id"=>$course,
            ":session_id"=>$session,
            ":student_id"=>$student,
            ":on_date"=>$ondate,
            ":status"=>$status,
            ":year" => $year,
            ":month" => $month
        ]);
            //$s->execute();
            $rv=[1];
        }
        catch(Exception $e){
            //$rv = [-1, "error" => $e->getMessage()];
            $c= "update attendance_details
                set status=:status 
                where session_id=:session_id 
                and course_id=:course_id 
                and faculty_id=:faculty_id 
                and student_id=:student_id 
                and on_date=:on_date";
            $s=$dbo->conn->prepare($c);
            try{
                $s->execute([
                ":faculty_id"=>$fac,
                ":course_id"=>$course,
                ":session_id"=>$session,
                ":student_id"=>$student,
                ":on_date"=>$ondate,
                ":status"=>$status]);
                //$s->execute();
                $rv=[1];
            }
            catch(Exception $ee){
                $rv=[$e->getMessage()];
            }
        }

         //first change 
        // After saving or updating, update monthly attendance
        $this->updateMonthlyAttendance($dbo, $student, $course, $year, $month,$status);

        return $rv;
    }

    // Move the monthly attendance update function here
    private function updateMonthlyAttendance($dbo, $studentid, $courseid, $year, $month,$status) {
        
        if($status="NO"){

             // Step 3: Update the present_days in monthly_attendance if there are 'NO' status records
                $sql = "UPDATE monthly_attendance ma
                JOIN (
                    SELECT student_id, course_id, year, month, COUNT(*) AS no_days
                    FROM attendance_details
                    WHERE status = 'NO'
                    AND student_id = :student_id
                    AND course_id = :course_id
                    AND year = :year
                    AND month = :month
                    GROUP BY student_id, course_id, year, month
                ) ad ON ma.student_id = ad.student_id
                AND ma.course_id = ad.course_id
                AND ma.year = ad.year
                AND ma.month = ad.month
                SET ma.present_days = ma.present_days - 1, 
                    ma.percentage = ((ma.present_days - 1) / ma.total_days) * 100";

            $stmt = $dbo->conn->prepare($sql);
            $stmt->execute([
            ':student_id' => $studentid,
            ':course_id' => $courseid,
            ':year' => $year,
            ':month' => $month
            ]);
        }

        $sql = "INSERT INTO monthly_attendance (student_id, course_id, year, month, total_days, present_days, percentage)
                SELECT student_id, course_id, :year AS year, :month AS month, 12 AS total_days,
                       LEAST(COUNT(*), 12) AS present_days, (LEAST(COUNT(*), 12) / 12) * 100 AS percentage
                FROM attendance_details
                WHERE student_id = :student_id 
                  AND course_id = :course_id 
                  AND YEAR(on_date) = :year 
                  AND MONTH(on_date) = :month
                  AND status = 'YES'
                GROUP BY student_id, course_id,YEAR(on_date), MONTH(on_date)
                ON DUPLICATE KEY UPDATE present_days = VALUES(present_days), percentage = VALUES(percentage)";

        $stmt = $dbo->conn->prepare($sql);
        $stmt->execute([
            ':student_id' => $studentid,
            ':course_id' => $courseid,
            ':year' => $year,
            ':month' => $month
        ]);
    }

    public function getPresentListOfAClassByAFacOnADate($dbo,$session,$course,$fac,$ondate){
        $c="select student_id from attendance_details 
        where session_id=:session_id and course_id=:course_id and faculty_id=:faculty_id
        and on_date=:on_date and status='YES'";
        $s=$dbo->conn->prepare($c);
        try{
            $s->execute([":session_id"=>$session,":course_id"=>$course,":faculty_id"=>$fac,":on_date"=>$ondate]);
            $rv=$s->fetchAll(PDO::FETCH_ASSOC);
        }
        catch(Exception $e){
            
        }
        return $rv;
    }
    public function getAttendanceReport($dbo,$session,$course,$fac){
        $report=[];
        $sessionName='';
        $facName='';
        $courseName='';

        $c="select * from session_details where  id=:id";
        $s=$dbo->conn->prepare($c);
        try
        {
            $s->execute([":id"=>$session]);
            $sd=$s->fetchAll(PDO::FETCH_ASSOC)[0];
            $sessionName=$sd['year']." ".$sd['term'].$sd['section'];
        }
        catch(Exception $e)
        {

        }
        $c="select * from faculty_details where  id=:id";
        $s=$dbo->conn->prepare($c);
        try
        {
            $s->execute([":id"=>$fac]);
            $sd=$s->fetchAll(PDO::FETCH_ASSOC)[0];
            $facName=$sd['name'];
        }
        catch(Exception $e)
        {

        }

        $c="select * from course_details where  id=:id";
        $s=$dbo->conn->prepare($c);
        try
        {
            $s->execute([":id"=>$course]);
            $sd=$s->fetchAll(PDO::FETCH_ASSOC)[0];
            $courseName=$sd['code'].'-'.$sd['tilte'];
        }
        catch(Exception $e)
        {

        }
         array_push($report,["Session:",$sessionName]);
         array_push($report,["Course:",$courseName]);
         array_push($report,["Faculty:",$facultyName]);
        $total=0;
        $start='';
        $end='';
        $c="select distinct on_date from attendance_details where session_id=:session_id and course_id=:course_id and faculty_id=:faculty_id order by on_date";
        $s= $dbo->conn->prepare($c);
        try{
            $s->execute([":session_id"=>$session,":course_id"=>$course,":faculty_id"=>$fac]);
            $rv= $s->fetchAll(PDO::FETCH_ASSOC);
            $total=count($rv);
            if($total>0){
                $start=$rv[0]['on_date'];
                $end=$rv[$total-1]['on_date'];

            }

        }
        catch(Exception $ee){

        }
        
        array_push($report,["total",$total]);
        array_push($report,["start",$start]);
        array_push($report,["end",$end]);

        $rv=[];

        $c="select rsd.id,rsd.roll_no,rsd.name,count(ad.on_date) as attended from (select sd.id,sd.roll_no,sd.name,crd.session_id,crd.course_id from student_details as sd,coursed_registration as crd where sd.id =crd.student_id and crd.session_id=:session_id and crd.course_id=:course_id) as rsd left join attendance_details as ad on rsd.id = ad.student_id AND rsd.course_id=ad.course_id and status='YES' and ad.faculty_id=:faculty_id group by rsd.id ";
        $s= $dbo->conn->prepare($c);
        try{
            $s->execute([":session_id"=>$session,":course_id"=>$course,":faculty_id"=>$fac]);
            $rv= $s->fetchAll(PDO::FETCH_ASSOC);

        }
        catch(Exception $ee){

        }
        for($i=0;$i<count($rv);$i++){
            $rv['$i']['percent']=0.00;
            if($total>0){
                $rv[$i]['percent']=round($rv[$i]['attended']/$total*100.0,2);
            }
        }
        array_push($report,["slno","rollno","name","attended","percent"]);
        $report =array_merge($report,$rv);


        return $report;
    }
}
         //get fac,session,course
        /*$sessionName='';
        $facName='';
        $courseName='';
       
        $c="select * from session_details where  id=:id";
        $s=$dbo->conn->prepare($c);
        try
        {
            $s->execute([":id"=>$session]);
            $sd=$s->fetchAll(PDO::FETCH_ASSOC)[0];
            $sessionName=$sd['year']." ".$sd['term'].$sd['section'];
        }
        catch(Exception $e)
        {

        }

        $c="select * from faculty_details where  id=:id";
        $s=$dbo->conn->prepare($c);
        try
        {
            $s->execute([":id"=>$fac]);
            $sd=$s->fetchAll(PDO::FETCH_ASSOC)[0];
            $facName=$sd['name'];
        }
        catch(Exception $e)
        {

        }

        $c="select * from course_details where  id=:id";
        $s=$dbo->conn->prepare($c);
        try
        {
            $s->execute([":id"=>$course]);
            $sd=$s->fetchAll(PDO::FETCH_ASSOC)[0];
            $courseName=$sd['code'].'-'.$sd['tilte'];
        }
        catch(Exception $e)
        {

        }
        array_push($report,["Session",$sessionName]);
        array_push($report,["Course",$courseName]);
        array_push($report,["Faculty",$facName]);
        //first get the total number of classes
        //$total=12;
       
        //$c="SELECT DISTINCT on_date FROM attendance_details WHERE session_id=:session_id AND course_id=:course_id AND faculty_id=:faculty_id;";
       // $s=$dbo->conn->prepare($c);
        //try{
           // $s->execute([":session_id" => $session, ":course_id" => $course, ":faculty_id" => $fac]);
            //$rv=$s->fetchAll(PDO::FETCH_ASSOC);
            //$total=count($rv);
            //if($total>0){
                //$start =$rv[0]['on_date'];
                //$end=$rv[$total-1]['on_date'];
            //}
        //}
       // catch(Exception $ee){

        //}
        
        array_push($report,["total days",12]);
      
        $rv=[];
        //get the number of attended classes for each student
        $c="SELECT * FROM `attendance_details`WHERE session_id=:session_id,faculty_id=:faculty_id,course_id=:course_id";
        $s=$dbo->conn->prepare($c);
        try{
            $s->execute([":session_id" => $session, ":course_id" => $course, ":faculty_id" => $fac]);
            $rv=$s->fetchAll(PDO::FETCH_ASSOC);
          
        }
        catch(Exception $ee){

        }
        
        //compute the precent
        /*for($i=0;$i<count($rv);$i++){
            $total=12;
           $row= $rv[$i];
            if($row['present_days']>0){
                $rv[$i]['percent']=round($rv[$i]['present_days']/$total*100.0,2);
            }else{
                $rv[$i]['percent'] = 0;
            }
        }*/
        /*array_push($report,["Student ID", "couser-id", "faculty_id", "session_id","on date", "Status", "Year", "Month"]);
        foreach ($rv as $student) {
            array_push($report, [
                $student['student_id'], 
                $student['course_id'], 
                $student['faculty_id'], 
                $attendance['session_id'],
                $attendance['on_date'],
                $attendance['status'],
                $attendance['year'],
                $attendance['month']
            ]);
        }
        $report=array_merge($report,$rv);
        //return the result
        return $report;
    }*/


?>