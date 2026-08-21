function tryLogin(){
    let un=$("#txtUsername").val();
    let pw=$("#txtPassword").val();
    if(un.trim()!=="" && pw.trim()!="")
        {
           //make an ajax call
         $.ajax({
            url:"ajaxhandler/loginAjax.php",
            type:"POST",
            dataType:"json",
            data:{user_name:un,password:pw,action:"verifyUser"},
            beforeSend:function(){
                //if you want to do something before making the call
                //alert("about to make a ajax call");
                $("#diverror").removeClass("applyerrordiv");
                $("#lockscreen").addClass("applylockscreen");
                //$("#errormessage").text("");
            },
            success:function(rv){
                //if the ajax call was successful,result will be in rv
                //alert(JSON.stringify(rv));//get the data in json , change into string
                //alert(rv['id']);
                $("#lockscreen").removeClass("applylockscreen");
                if(rv['status']=="ALL OK"){
                    document.location.replace("attendance.php");
                }
                else if(rv['status']=="ALL OK FOR ADMIN"){
                    document.location.replace("admin.php");
                }
                else{
                    //alert(JSON.stringify(rv['name']));
                    $("#diverror").addClass("applyerrordiv");
                    $("#errormessage").text(rv['status']);
                }
            },
            error:function(xhr, status, error){
                alert("Oops, something went wrong. Status: " + status + ", Error: " + error);
                console.log("Response Text: " + xhr.responseText); // Log the full response
            },
          }) ;
          
    }
}
//do everything when the docunment is loaded
$(function(e){
    //capture the key up event

    $(document).on("keyup","input",function(e){
                $("#diverror").removeClass("applyerrordiv");
                $("#errormessage").text("");
        let un = $("#txtUsername").val();
        let pw = $("#txtPassword").val();
        if(un.trim()!=="" && pw.trim()!==""){
            $("#btnLogin").removeClass("inactivecolor");
            $("#btnLogin").addClass("activecolor");
        }
        else{
            $("#btnLogin").removeClass("activecolor");
            $("#btnLogin").addClass("inactivecolor");
        }
    });
    $(document).on("click","#btnLogin",function(e){
        tryLogin();
    });
});