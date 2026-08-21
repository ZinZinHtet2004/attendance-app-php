<?php
$path=$_SERVER['DOCUMENT_ROOT'];
require_once $path."/attendanceapp/database/database.php";
class adminAttendance{
    public function getmonthInASession($dbo,$sessionid){
        $rv=[];
        $c="SELECT DISTINCT DATE_FORMAT(on_date, '%M')  AS month_name,
        YEAR(on_date) AS year_name,year,month
        FROM attendance_details where session_id=:sessionid order by year";
        $s=$dbo->conn->prepare($c);
        try{
            $s->execute([":sessionid"=>$sessionid]);
            $rv=$s->fetchAll(PDO::FETCH_ASSOC);
        }
        catch(Exception $e){
            return "Query error: " . $e->getMessage();
        }
        return $rv;
    }

    public function getAttendanceOfStudents($dbo,$sessionid,$month,$year)
    {
        $rv=[];
        $c="SELECT distinct
            sd.roll_no AS Roll_No, 
            sd.name AS Name, 
            ma.year AS Year, 
            ma.month AS Month, 
            cd.code AS Course, 
            ma.present_days AS Present_Days, 
            ma.total_days AS Total_Days, 
            ma.percentage AS Percentage
        FROM 
            student_details sd
        
        JOIN 
            monthly_attendance ma ON sd.id = ma.student_id
        JOIN 
            course_details cd ON ma.course_id = cd.id
        JOIN
            coursed_registration fd ON sd.id = fd.student_id   
            WHERE fd.session_id=:sessionid AND ma.month=:month AND ma.year=:year
        ORDER BY 
            sd.id, ma.month;";

        $s =$dbo->conn->prepare($c);
        try{
            $s->execute([":sessionid"=>$sessionid,":month"=>$month,":year"=>$year]);
            $rv=$s->fetchAll(PDO::FETCH_ASSOC);
        }
        catch(Exception $e){

        }
        return $rv;
    }
} 