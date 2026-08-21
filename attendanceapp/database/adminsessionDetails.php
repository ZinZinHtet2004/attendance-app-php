<?php
$path =$_SERVER['DOCUMENT_ROOT'];
require_once $path."/attendanceapp/database/database.php";
class adminSessionDetails
{
    public function getSession($dbo){
        //the new query
        session_start();
        $teacher_id=$_SESSION['current_admin'];
        //this database connection will pass as an argunment
        $rv=[];
        //$c="select * from session_details";
        $c="SELECT * FROM `session_details` WHERE id>=9 AND id<=10;";
        
        $s=$dbo->conn->prepare($c);
        try{
            $s->execute();
            $rv=$s->fetchAll(PDO::FETCH_ASSOC);//get the result in the form of associative array

        }
        catch(Exception $e){
            return "Query error: " . $e->getMessage();
        }
        return $rv;
    }

}
?>