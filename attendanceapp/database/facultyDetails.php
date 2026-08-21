<?php
$path=$_SERVER['DOCUMENT_ROOT'];
require_once $path."/attendanceapp/database/database.php";
class faculty_details{
    public function verifyUser($dbo,$un,$pw){
        $rv=["id"=>-1,"name"=>"","status"=>"ERROR"];

        $c="select id,password,name from faculty_details where username=:un";//un is a placeholder for actual data
        $s=$dbo->conn->prepare($c);
        try{
            $s->execute([":un"=>$un]);
            if($s->rowCount()>0){
                $result=$s->fetchAll(PDO::FETCH_ASSOC)[0];
                if($result['password']==$pw){
                    //all ok
                    $rv=["id"=>$result['id'],"name"=>$result['name'],"status"=>"ALL OK"];
                }
                else{
                    //pw does not match
                    $rv=["id"=>$result['id'],"status"=>"Wrong Password"];
                }
            }else
                { 
                $c="select id,password,name from admin where username=:un";//un is a placeholder for actual data
                $s=$dbo->conn->prepare($c);
                try{
                    $s->execute([":un"=>$un]);
                    if($s->rowCount()>0){
                        $result=$s->fetchAll(PDO::FETCH_ASSOC)[0];
                        if($result['password']==$pw){
                            //all ok
                            $rv=["id"=>$result['id'],"name"=>$result['name'],"status"=>"ALL OK FOR ADMIN"];
                        }
                        else{
                            //pw does not match
                            $rv=["id"=>$result['id'],"status"=>"Wrong Password for admin"];
                        }
                    }
                    else{
                        //user name does not exist
                        $rv=["id"=>-1,"status"=>"User Name Does Not Exist"];
                    }
                    //user name does not exist
                    //$rv=["id"=>-1,"status"=>"User Name Does Not Exist"];
                }
        catch(PDOException $e){
            $rv = ["id" => -1, "status" => "Error: ".$e->getMessage()];
        }
    }
    } catch (PDOException $e) {
        $rv = ["id" => -1, "status" => "Error: ".$e->getMessage()];
    }
        return $rv;
    }
    public function getCourseInASession($dbo,$sessionid,$facid){
        $rv=[];
        $c="select cd.id,cd.code,cd.tilte from course_allotment 
        as ca,course_details as cd where ca.course_id=cd.id and faculty_id=:facid and 
        session_id=:sessionid";
        $s=$dbo->conn->prepare($c);
        try{
            $s->execute([":facid"=>$facid,":sessionid"=>$sessionid]);
            $rv=$s->fetchAll(PDO::FETCH_ASSOC);
        }
        catch(Exception $e){
            return "Query error: " . $e->getMessage();
        }
        return $rv;
    }
}
?>