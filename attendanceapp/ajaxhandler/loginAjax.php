
<?php
$path =$_SERVER['DOCUMENT_ROOT'];
require_once $path."/attendanceapp/database/database.php";
require_once $path."/attendanceapp/database/facultyDetails.php";

session_start(); // Ensure this is called before setting session variables

$action =$_REQUEST["action"];
if(!empty($action))
{
  if($action=="verifyUser")
  {
    //retrive what was sent
    $un=$_POST["user_name"];
    $pw=$_POST["password"];
    //$rv=["un"=>$un,"pw"=>$pw];
    //echo json_encode($rv);
    //check it in database
    $dbo =new Database();
    $fdo=new faculty_details();
    $rv= $fdo->verifyUser($dbo,$un,$pw);
    
    if($rv['status']=="ALL OK")
    {
     
      $_SESSION['current_user']=$rv['id'];
      $_SESSION['current_user_name']=$rv['name'];
    }
    else if($rv['status']=="ALL OK FOR ADMIN"){
     
      $_SESSION['current_admin']=$rv['id'];
      $_SESSION['current_admin_name']=$rv['name'];
    }
   for($i=0;$i<100000;$i++)
   {
    for($j=0;$j<1000;$j++){
      
    }
   }
    echo json_encode($rv);// transfer the data into login.js
  }
}
?>