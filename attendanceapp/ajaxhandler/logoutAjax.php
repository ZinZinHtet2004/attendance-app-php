<?php
session_start();
unset($_SESSION["current_user"]);
unset($_SESSION["current_user_name"]);
unset($_SESSION["current_admin"]);
unset($_SESSION["current_admin_name"]);
$rv=[];
echo json_encode($rv);
?>