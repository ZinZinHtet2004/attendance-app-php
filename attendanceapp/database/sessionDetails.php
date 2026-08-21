<?php
$path =$_SERVER['DOCUMENT_ROOT'];
require_once $path."/attendanceapp/database/database.php";
class SessionDetails
{
    public function getSession($dbo){
        //the new query
        session_start();
        $teacher_id=$_SESSION['current_user'];
        //this database connection will pass as an argunment
        $rv=[];
        //$c="select * from session_details  ORDER BY id ASC";
        $c="SELECT sd.id, sd.year, sd.term, sd.section
        FROM session_details sd
        JOIN course_allotment ca ON sd.id = ca.session_id
        JOIN faculty_details fd ON ca.faculty_id = fd.id
        WHERE fd.id =:facid";
        
        $s=$dbo->conn->prepare($c);
        try{
            $s->execute([":facid"=>$teacher_id]);
            $rv=$s->fetchAll(PDO::FETCH_ASSOC);//get the result in the form of associative array

        }
        catch(Exception $e){
            return "Query error: " . $e->getMessage();
        }
        return $rv;
    }

}
?>