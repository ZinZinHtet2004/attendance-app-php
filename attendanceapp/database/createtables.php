<?php
$path = $_SERVER["DOCUMENT_ROOT"];
require_once $path."/attendanceapp/database/database.php";
function clearTable($dbo,$tabName){
    $c="delete from :tabname";
    $s=$dbo->conn->prepare($c);
    try{
        $s->execute([":tabname"=>$tabName]);
    }
    catch(PDOException $oo){

    }
}

$dbo = new Database();//get connection

$c="create table student_details
(
id int auto_increment primary key,
roll_no varchar(20) unique,
name varchar(50)
)";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
    echo "<br>student_details created";
}
catch(PDOException $o){
    echo "<br>student details not created";
}
$c="create table course_details
(
id int auto_increment primary key,
code varchar(20) unique,
tilte varchar(50),
credit int
)";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
    echo "<br>course_details created";
}
catch(PDOException $o){
    echo "<br>course details not created";
}
$c="create table faculty_details
(
id int auto_increment primary key,
username varchar(20) unique,
name varchar(100),
password varchar(50)
)";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
    echo "<br>faculty_details created";
}
catch(PDOException $o){
    echo "<br>faculty details not created";
}
$c="create table session_details
(
id int auto_increment primary key,
year int,
term varchar(50),
unique(term,year)
)";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
    echo "<br>session_details created";
}
catch(PDOException $o){
    echo "<br>session details not created";
}
$c="create table coursed_registration
(
student_id int,
course_id int,
session_id int,
primary key(student_id,course_id,session_id)
)";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
    echo "<br>course registration created";
}
catch(PDOException $o){
    echo "<br>course registration not created";
}
$c="create table course_allotment
(
faculty_id int,
course_id int,
session_id int,
primary key(faculty_id,course_id,session_id)
)
";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
    echo "<br>course allotment created";
}
catch(PDOException $o){
    echo "<br>course allotment not created";
}
$c="create table attendance_details
(
faculty_id int,
course_id int,
session_id int,
student_id int,
on_date date,
status varchar(10),
primary key(faculty_id,course_id,session_id,student_id,on_date)
)
";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
    echo "<br>attendance detail created";
}
catch(PDOException $o){
    echo "<br>attendance detail not created";
}

$c="insert  into student_details(id,rollno,name) values(1,'10','zinzinhtet'),(2,'11','su su'),(3,'12','kyaw kyaw'),(4,'13','aye aye')";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
}
catch(PDOException $o){
    echo "<br>duplicate entry";
}
$c="insert  into faculty_details(id,username,name,password) values(1,'MM','myamya','123'),(2,'TH','Thiha','123'),(3,'KK','khinkhin','123'),(4,'WW','winwin','123')";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
}
catch(PDOException $o){
    echo "<br>duplicate entry";
}

$c="insert  into student_details(id,roll_no,name) values(1,'10','zinzinhtet'),(2,'11','su su'),(3,'12','kyaw kyaw'),(4,'13','aye aye')";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
}
catch(PDOException $o){
    echo "<br>duplicate entry";
}
$c="insert  into session_details(id,year,term) values(1,2024,'SPRING SEMESTER'),(2,2024,'AUTUMN SEMESTER')";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
}
catch(PDOException $o){
    echo "<br>duplicate entry";
}

$c="insert  into course_details(id,code,tilte,credit) values(1,'database management system','C0321',2),(2,'Pattern recogonization','C0215',3),(3,'Data mining','CS112',4),(4,'Artificial intelligent','CS670',4),(5,'Theory of computing','C0432',3),(6,'networking','CS673',1)";
$s=$dbo->conn->prepare($c);
try{
    $s->execute();
}
catch(PDOException $o){
    echo "<br>duplicate entry";
}
//if any rcord already there in the table delete them
clearTable($dbo,"coursed_registration");

$c="insert into coursed_registration 
(student_id,course_id,session_id)
values
(:sid,:cid,:sessid)";
$s=$dbo->conn->prepare($c);

//iterate over all the 24 students
//for each of them chose max 3 random courses,from 1 to 6

for($i=1;$i<=4;$i++)//for each student
{
    for($j=0;$j<3;$j++)// max course 3 but min course 1
    {
        $cid=rand(1,6);//couse id random from 1 to 6
        //insert the selected course into course_registration table for
        //session 1 and student_id $i
        try{
            $s->execute([":sid"=>$i,":cid"=>$cid,":sessid"=>1]);//if random number is duplicate then it will violate the primary key 
            //and handle in the catch block silently.
        }
        catch(PDOException $pe){

        }
        //repeat for session 2
        $cid=rand(1,6);
        //insert the selected course into course_registration table for
        //session 2 and student_id $i
        try{
            $s->execute([":sid"=>$i,":cid"=>$cid,":sessid"=>2]);
        }
        catch(PDOException $pe){

        }
    }
}

//if any rcord already there in the table delete them
clearTable($dbo,"course_allotment");

$c="insert into course_allotment 
(faculty_id,course_id,session_id)
values
(:fid,:cid,:sessid)";
$s=$dbo->conn->prepare($c);

//iterate over all the 6 teachers
//for each of them chose max 2 random courses,from 1 to 6

for($i=1;$i<=4;$i++)
{
    for($j=0;$j<2;$j++)
    {
        $cid=rand(1,6);
        //insert the selected course into course_allotment table for
        //session 1 and fac_id $i
        try{
            $s->execute([":fid"=>$i,":cid"=>$cid,":sessid"=>1]);
        }
        catch(PDOException $pe){

        }
        //repeat for session 2
        $cid=rand(1,6);
        //insert the selected course into course_allotment table for
        //session 2 and fac_id $i
        try{
            $s->execute([":fid"=>$i,":cid"=>$cid,":sessid"=>2]);
        }
        catch(PDOException $pe){

        }
    }
}
?>