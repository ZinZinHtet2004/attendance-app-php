<?php
$path =$_SERVER['DOCUMENT_ROOT'];
require_once $path."/attendanceapp/database/database.php";
require_once $path."/attendanceapp/database/adminsessionDetails.php";
require_once $path."/attendanceapp/database/adminAttendance.php";
require_once $path."/attendanceapp/database/courseRegistrationDetails.php";
require_once $path."/attendanceapp/database/attendanceDetails.php";

if(isset($_REQUEST["action"])){
    $action =$_REQUEST['action'];
    if($action=="getSession"){
        //get the session from DB
        //and return to the client

        $dbo = new Database();
        $sobj =new adminSessionDetails();
        $rv= $sobj->getSession($dbo);
        //$rv=["2023 spring","2023 autumn"];
       
        echo json_encode($rv);
    }
    if($action=="getmonthforeachsession"){
        //fetch the courses taken by fac in sess
            $sessionid = $_POST['sessionid'];
            $dbo=new Database();
            $fo =new adminAttendance();
      
          $rv=$fo->getmonthInASession($dbo,$sessionid);
          echo json_encode($rv);
      }
      if($action=="getAttendanceList"){
        //fetch the courses taken by fac in sess
              $month = $_POST['month'];
              $year = $_POST['year'];
              $sessionid = $_POST['sessionid'];
            
              $dbo=new Database();
              $crgo =new adminAttendance();
              $allStudents= $crgo->getAttendanceOfStudents($dbo,$sessionid,$month,$year);
                //let get the attendance of these student on that day by the faculty id
                //$ado = new attendanceDetails();
                //$presentStudents=$ado->getPresentListOfAClassByAFacOnADate($dbo,$sessionid,$classid,$facid,$ondate);
                //lets iterate offer all students and mark them present
                //if in presentlist
                //for($i=0;$i<count($allStudents);$i++)
                //{
                   // $allStudents[$i]['isPresent']='NO';//by default no
                   
                    //for($j=0;$j<count($presentStudents);$j++)
                    //{
                        //if($allStudents[$i]['id']==$presentStudents[$j]['student_id'])
                       // {
                           // $allStudents[$i]['isPresent']='YES';
                            //break;
                       // }
                    //}
                //}
                echo json_encode($allStudents);
      }
}    