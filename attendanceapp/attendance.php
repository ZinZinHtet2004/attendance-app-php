<?php 
session_start();
if(isset($_SESSION["current_user"])){
    $facid= $_SESSION["current_user"];
    $facname=$_SESSION["current_user_name"];
}
else{
    header("location:"."/attendanceapp/login.php");
    die();
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/attendance.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&display=swap" rel="stylesheet">
    <title>Document</title>
</head>
<body>
<!--
 <h1>Hello</h1>
    <button id="btnlogout">Log Out</button>
-->
    <div class="page">
        <div class="header-area">
           <div class="logo-area"><h2 class="logo">ATTENDANCE APP</h2></div>
           <div id="username"><i class="fa-regular fa-user"></i><span><?php echo($facname)?></span></div>
            <div class="logout-area">
                <button class="btnlogout" id="btnlogout"><i class="fas fa-sign-out-alt"></i>Log out</button>
            </div>
        </div>
        <div class="session-area">
            <div class="lable-area">
                <label>SESSION</label>
            </div>
            <div class="dropdown-area">
                <select class="ddlclass" id="ddlclass">
                <!-- <option>select one</option>
                <option>2023 Autumn</option>
                <option>2023 Spring</option>-->
                </select>
            </div>
        </div>
        <div class="classlist-area" id="classlist-area">
        <!--
        <div  class="classcard">cs012</div>
            <div  class="classcard">cs012</div>
            <div  class="classcard">cs012</div>
            <div  class="classcard">cs012</div>
            <div  class="classcard">cs012</div>
            <div  class="classcard">cs012</div>
            <div  class="classcard">cs012</div>
        -->
        </div>
        <div class="classdetails-area" id="classdetailsarea">
           <!-- <div class="classdetails">
                <div class="code-area">CS101</div>
                <div class="title-area">introduction to scientistific computation</div>
                <div class="ondate-area">
                    <input type="date"/>
                </div>
            </div>!-->
        </div>
        <div class="studentlist-area" id="studentlist-area">
           <!-- <div class="studentlist"><label>STUDENT LIST</label></div>
            <div class="studentdetails">
                <div class="slno-area">001</div>
                <div class="rollno-area">CSB21001</div>
                <div class="name-area">DAw HLA HLA HTWE</div>
                <div class="checkbox-area">
                    <input type="checkbox">
                </div>
            </div>
            <div class="studentdetails">
                <div class="slno-area">001</div>
                <div class="rollno-area">CSB21001</div>
                <div class="name-area">DAw HLA HLA HTWE</div>
                <div class="checkbox-area">
                    <input type="checkbox">
                </div>
            </div>!-->
           
        </div>
    </div>
    <input type="hidden" id="hiddenFacId" value=<?php echo($facid)?>>
    <input type="hidden" id="hiddenSelectedCourseId" value=-1>
    <script src="js/jquery.js"></script>
    <script src="js/attendance.js"></script>
</body>
</html>