<?php
$path =$_SERVER['DOCUMENT_ROOT'];
require_once $path."/attendanceapp/database/database.php";
require_once $path."/attendanceapp/database/sessionDetails.php";
require_once $path."/attendanceapp/database/facultyDetails.php";
require_once $path."/attendanceapp/database/courseRegistrationDetails.php";
require_once $path."/attendanceapp/database/attendanceDetails.php";

function createCSVReport($list,$filename)
{
    $error=0;
    $path =$_SERVER['DOCUMENT_ROOT'];
    $finalFileName=$path.$filename;
    try{
        $fp=fopen($finalFileName,"w");
        foreach($list as $line){
            fputcsv($fp,$line);
        }
    }
    catch(Exception $e){
        $error=1;
    }
    
}

if(isset($_REQUEST["action"])){
    $action =$_REQUEST['action'];
    if($action=="getSession"){
        //get the session from DB
        //and return to the client

        $dbo = new Database();
        $sobj =new SessionDetails();
        $rv= $sobj->getSession($dbo);
        //$rv=["2023 spring","2023 autumn"];
       
        echo json_encode($rv);
    }
    // data:{action:"getFacultyCourses",facid:facid,sessionid:sessionid},
    if($action=="getFacultyCourses"){
      //fetch the courses taken by fac in sess
            $facid = $_POST['facid'];
            $sessionid = $_POST['sessionid'];
        $dbo=new Database();
        $fo =new faculty_details();
    
        $rv=$fo->getCourseInASession($dbo,$sessionid,$facid);
        echo json_encode($rv);
    }
    // data:{facid:facid,ondate:ondate,sessionid:sessionid,classid:classid,action:"getStudentList"}
    if($action=="getStudentList"){
        //fetch the courses taken by fac in sess
              $classid = $_POST['classid'];
              $sessionid = $_POST['sessionid'];
              $facid = $_POST['facid'];
              $ondate = $_POST['ondate'];
              $dbo=new Database();
              $crgo =new courseRegistrationDetails();
              $allStudents= $crgo->getRegisteredStudents($dbo,$sessionid,$classid);
                //let get the attendance of these student on that day by the faculty id
                $ado = new attendanceDetails();
                $presentStudents=$ado->getPresentListOfAClassByAFacOnADate($dbo,$sessionid,$classid,$facid,$ondate);
                //lets iterate offer all students and mark them present
                //if in presentlist
                for($i=0;$i<count($allStudents);$i++)
                {
                    $allStudents[$i]['isPresent']='NO';//by default no
                    for($j=0;$j<count($presentStudents);$j++)
                    {
                        if($allStudents[$i]['id']==$presentStudents[$j]['student_id'])
                        {
                            $allStudents[$i]['isPresent']='YES';
                            break;
                        }
                    }
                }
                echo json_encode($allStudents);
      }

      //action:"saveattendance",studentid:studentid,courseid:courseid,
      //facultyid:facultyid,sessionid:sessionid,ondate:ondate
    if($action=="saveattendance"){
        //fetch the courses taken by fac in sess
              $courseid = $_POST['courseid'];
              $sessionid = $_POST['sessionid'];
              $facultyid = $_POST['facultyid'];
              $studentid = $_POST['studentid'];
              $ondate = $_POST['ondate'];
              $status = $_POST['ispresent'];
              $dbo=new Database();
              $ado =new attendanceDetails();
              $rv= $ado->saveAttendance($dbo, $sessionid,$courseid,$facultyid,$studentid,$ondate,$status);
                //$rv=[];
                echo json_encode($rv);
      }
    //action:"downloadReport",sessionid:sessionid,classid:classid,facid:facid
    if($action=="downloadReport"){
        //fetch the courses taken by fac in sess
              $courseid = $_POST['classid'];
              $sessionid = $_POST['sessionid'];
              $facultyid = $_POST['facid'];
             
              $dbo=new Database();
              $ado =new attendanceDetails();
             // $rv= $ado->saveAttendance($dbo, $sessionid,$courseid,$facultyid,$studentid,$ondate,$status);
            //$rv=[];
            //lets first create a dummy csv
            //we need an array  of arrays,each array is a line
            $list =[
                [1,"CSB21001",20.00],
                [2,"CSB21002",30.00],
                [3,"CSB21003",40.00]
            ];
            $list =$ado->getAttendanceReport($dbo, $sessionid,$courseid,$facultyid );
            //this list we have to generate ,the actual one
            $filename= "/attendanceapp/report.csv";
            $rv= ["filename"=>$filename];
            createCSVReport($list,$filename);
            echo json_encode($rv);
      }
    }
?>
