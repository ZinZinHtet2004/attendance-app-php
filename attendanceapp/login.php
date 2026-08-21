<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>login page</title>
    <link  rel="stylesheet" href="css/login.css">
    <link  rel="stylesheet" href="css/loader.css">
</head>
<body>
    <div class="loginform">
        <div class="inputgroup topmarginlarge">
            <input type="text" id="txtUsername" required>
            <label for="txtUsername" id="lblUsername">Username</label>
        </div>
        <div class="inputgroup topmarginlarge">
            <input type="password" id="txtPassword" required>
            <label for="txtPassword" id="lblPassword">Password</label>
        </div>
        <div class="divcallforcation topmarginlarge">
            <button class="btnlogin inactivecolor" id="btnLogin" >LOGIN</button>
        </div>
        <div  class="diverror topmarginlarge" id="diverror">
            <label class="errormessage" id="errormessage">Error goes here</label>
        </div>
    </div>
    <div class="lockscreen" id="lockscreen">
        <div class="spinner" id="spinner"></div>
        <label class="lblwait topmarginlarge" id="lblwait">PLEASE WAIT</label>
    </div>
    <script src="js/jquery.js"></script>
    <script src="js/login.js"></script>
</body>
</html>