/**
 * function loadSession(){
    //make an ajax call and load the session from db.
    $.ajax({
        url:"",
        type:"",
        dataType:"",
        data:"",
        beforeSend:function(e){

        },
        success:function(rv){

        },
        error:function(e){

        }

    });
}
 * 
 */
function getSessionHtml(rv){
    let x=``;
        x=`<option value=-1>select the class</option>`;
        let i=0;
        for(i=0;i<rv.length;i++){
            let cs=rv[i];
            x= x+`<option value=${cs['id']}>${cs['year']+"/ "+cs['term']+"/ "+cs['section']}</option>`;
        }
    return x;
}

function loadSession(){
    //make an ajax call and load the session from db.
    $.ajax({
        url:"ajaxhandler/AttandanceAjax.php",
        type:"POST",
        dataType:"json",
        data:{action:"getSession"},
        beforeSend:function(e){

        },
        success:function(rv){
            //alert(JSON.stringify(rv));
             //let create the html from rv dynamitcally
            let x= getSessionHtml(rv);//get the return value of function
           $("#ddlclass").html(x);//set and replace the html tag inside #ddlclass element
        },
        error:function(xhr, status, error){
            alert("Oops, something went wrong. Status: " + status + ", Error: " + error);
            console.log("Response Text: " + xhr.responseText); // Log the full response
        }

    });
}
function getCourseCardHTML(classlist){
    let x=``;
            x=``;
            let i=0;
            for(i=0;i<classlist.length;i++){
                let cc=classlist[i];
                let safeJSON = encodeURIComponent(JSON.stringify(cc));
                x=x+`<div  class="classcard" data-classobject=${safeJSON}>${cc['tilte']}</div>`;
            }
    return x;
}

function  fetchFacultyCourse(facid,sessionid){
    //get all course taken by the lodged in faculty
    //for the selected session
    //from DB
    //by an ajax call
    $.ajax({
        url:"ajaxhandler/attandanceAjax.php",
        type:"POST",
        dataType:"json",
        data:{action:"getFacultyCourses",facid:facid,sessionid:sessionid},
        beforeSend:function(e){
        },
        success:function(rv){
            //alert(JSON.stringify(rv));
            let x=getCourseCardHTML(rv);
            $("#classlist-area").html(x);
        },
        error:function(xhr, status, error){
            alert("Oops, something went wrong. Status: " + status + ", Error: " + error);
            console.log("Response Text: " + xhr.responseText); // Log the full response
        }

    });
}
function getClassdetailsAreaHTML(classobject){
    let dObj= new Date();
    let ondate=`2023-02-01`;//if there is no zero infront of day and month it won't show it
    let year = dObj.getFullYear();//xxxx format
    let month= dObj.getMonth()+1;//return 0-11
    if(month<10){
        month="0"+month;//it is a string now
    }
    let day = dObj.getDate();//1-31
    if(day<10){
        day ="0"+day;//it is a string now
    }
    ondate= year+"-"+month+"-"+day;
    //alert(ondate);
    let x=`<div class="classdetails">
                <div class="code-area">${classobject['tilte']}</div>
                <div class="title-area">${classobject['code']}</div>
                <div class="ondate-area">
                    <input type="date" value='${ondate}' id="dtpondate"/>
                </div>
            </div>`;
    return x;
}

function getStudentListHtml(studentList){
    let x=`<div class="studentlist"><label>STUDENT LIST</label></div>`
        let i=0;
        for(i=0;i<studentList.length;i++){
            let cs=studentList[i];
            let checkedState=``;
            let rowcolor="absentcolor";
            let checkstatus ="hide";
            if(cs['isPresent']=='YES')
            {
                checkedState=`checked`;
                rowcolor="presentcolor";
                checkstatus="show";
            }
            //we want different color for checked and unchecked row
            x=x+`<div class="studentdetails ${rowcolor}" id="student${cs['id']}">
                <div class="slno-area">${(i+1)}</div>
                <div class="rollno-area">${cs['roll_no']}</div>
                <div class="name-area">${cs['name']}</div>
                <div class="checkbox-area" data-studentid='${cs['id']}'>
                    <input type="checkbox"  class="cbpresent" data-studentid='${cs['id']}' ${checkedState}>
                    <span id="span${cs['id']}" class="${checkstatus}">Present</span>
                    <!--we will do it dynamtically-->
                </div>
            </div>`;
        }
        x=x+`<div class="reportsection">
                <button id="btnReport">REPORT</button>
            </div>
            <div id="divReport"></div>`;
    return x;
}

function fetchStudentList(sessionid,classid,facid,ondate){
    //make an ajax call and get the data from DB
    $.ajax({
        url:"ajaxhandler/AttandanceAjax.php",
        type:"POST",
        dataType:"json",
        data:{facid:facid,ondate:ondate,sessionid:sessionid,classid:classid,action:"getStudentList"},
        beforeSend:function(e){

        },
        success:function(rv){
            //console.log(JSON.stringify(rv));
            //get the student list html
           let x =getStudentListHtml(rv);
           $("#studentlist-area").html(x);
        },
        error:function(e){

        }

    });
}


function saveAttendance(studentid,courseid,facultyid,sessionid,ondate,ispresent){
    //make an ajax call and save the attendance of the student in db
    $.ajax({
        url:"ajaxhandler/AttandanceAjax.php",
        type:"POST",
        dataType:"json",
        data:{action:"saveattendance",ispresent:ispresent,studentid:studentid,courseid:courseid,facultyid:facultyid,sessionid:sessionid,ondate:ondate},
        beforeSend:function(e){

        },
        success:function(rv){
            //alert(JSON.stringify(rv));
            if(ispresent=="YES")
            {
                $("#student"+studentid).removeClass('absentcolor');
                $("#student"+studentid).addClass('presentcolor');
                // Show the span with "present"
                $("#student" + studentid + " .checkbox-area span").addClass('show').removeClass('hide');
            }
            else{
                $("#student"+studentid).removeClass('presentcolor');
                $("#student"+studentid).addClass('absentcolor');
                 // Hide the span with "present"
                 $("#student" + studentid + " .checkbox-area span").addClass('hide').removeClass('show');
            }
        },
        error:function(xhr, status, error){
            alert("Oops, something went wrong. Status: " + status + ", Error: " + error);
            console.log("Response Text: " + xhr.responseText); // Log the full response
        }

    });
}

function downloadCSV(sessionid,classid,facid){
    //make an ajax call to fetch from server
    $.ajax({
        url:"ajaxhandler/AttandanceAjax.php",
        type:"POST",
        dataType:"json",
        data:{action:"downloadReport",sessionid:sessionid,classid:classid,facid:facid},
        beforeSend:function(e){

        },
        success:function(rv){
           //alert(JSON.stringify(rv));
          //let download the file
          let x=`
          <object data=${rv['filename']} type="text/html" target="_parent"></object>`;
           $("#divReport").html(x);
        },
        error:function(xhr, status, error){
            alert("Oops, something went wrong. Status: " + status + ", Error: " + error);
            console.log("Response Text: " + xhr.responseText); // Log the full response
        }

    });
}
//as  long as the page is done loading,done the following
$(function(e)
{
    $(document).on("click","#btnlogout",function(ee){
        $.ajax(
            {
                url:"ajaxhandler/logoutAjax.php",
                type:"POST",
                dataType:"json",
                data:{id:1},
                beforeSend:function(e){

                },
                success:function(e){
                    document.location.replace("login.php");
                },
                error:function(e){
                    alert("something went wrong");
                }
            }
        )
    });
    loadSession();
    $(document).on("change","#ddlclass",function(e){

        $("#classlist-area").html(``);
        $("#classdetailsarea").html(``);
        $("#studentlist-area").html(``);

        let si=$("#ddlclass").val();
        if(si!==-1){
            let sessionid=si;
            let facid= $("#hiddenFacId").val();
            fetchFacultyCourse(facid,sessionid);
        }
    });
    $(document).on("click",".classcard",function(e){
        //what is the underlyning object
       let s= $(this).data('classobject');
       let classObject = JSON.parse(decodeURIComponent(s));
       //alert(classObject['id']);
        //remember the classid
       $("#hiddenSelectedCourseId").val(classObject['id']);
        
      let x= getClassdetailsAreaHTML(classObject);
      $("#classdetailsarea").html(x);
      //now fill the student list
      //for session and course
      let sessionid = $("#ddlclass").val();
      let classid=classObject['id'];
      let facid= $("#hiddenFacId").val();
      let ondate=$("#dtpondate").val();
      if(sessionid!=-1){
        //here we want to fetch the student list along with the atteandance
        //on current date. for that we also have to pass facid and ondate to the following function
        fetchStudentList(sessionid,classid,facid,ondate);
      }
     
    });
    $(document).on("click",".cbpresent",function(e){
        //alert("ok");
        let ispresent = this.checked;
        //ispresent is  a boolean value,convert it to Yes,NO
        if(ispresent){
            ispresent="YES";
        }
        else{
            ispresent="NO";
        }
        //alert(ispresent);
        //if we want to save the attendance we need to know
        //student_id,ispresent,course_id,facultyid,sessionid
        //date
        let studentid=$(this).closest('.checkbox-area').data('studentid');
        let courseid=  $("#hiddenSelectedCourseId").val();
        let facultyid=  $("#hiddenFacId").val();;
        let sessionid= $("#ddlclass").val();
        let ondate =$("#dtpondate").val();
       //alert("sid "+studentid +" cid "+courseid +" fid "+facultyid+" sessid "+sessionid +" "+ondate);
    
       saveAttendance(studentid,courseid,facultyid,sessionid,ondate,ispresent);
    });
    $(document).on("change","#dtpondate",function(e){
       // alert($("#dtpondate").val());
       //now load the student list on that day
       let sessionid = $("#ddlclass").val();
      let classid=$("#hiddenSelectedCourseId").val();
      let facid= $("#hiddenFacId").val();
      let ondate=$("#dtpondate").val();
      if(sessionid!=-1){
        //here we want to fetch the student list along with the atteandance
        //on current date. for that we also have to pass facid and ondate to the following function
        fetchStudentList(sessionid,classid,facid,ondate);
      }
    });
    $(document).on("click","#btnReport",function(e){
        //alert("CLICKED");
        //send the session course faculty to server
        //and get a csv filename in return
        //server will create the csv file which will contain
        //the report
        let sessionid = $("#ddlclass").val();
        let classid=$("#hiddenSelectedCourseId").val();
        let facid= $("#hiddenFacId").val();
       downloadCSV(sessionid,classid,facid);
    });
});