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
        url:"ajaxhandler/adminAjax.php",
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
                x=x+`<div  class="classcard" data-classobject=${safeJSON}>${cc['month_name']}/${cc['year_name']}</div>`;
            }
    return x;
}
function  getMonthForEachSession(sessionid){
    //get all course taken by the lodged in faculty
    //for the selected session
    //from DB
    //by an ajax call
    $.ajax({
        url:"ajaxhandler/adminAjax.php",
        type:"POST",
        dataType:"json",
        data:{action:"getmonthforeachsession",sessionid:sessionid},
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
            let sessionid = $("#ddlclass").val();
            let x=`<div class="classdetails">
            <div class="code-area">${classobject['month_name']}</div>
            <div class="title-area">${classobject['year']}</div>
        </div>`;
        return x;
        }

        function getStudentListHtml(studentList){
            let x=`<div class="studentlist"><label>STUDENT LIST</label></div>`
            //console.log(studentList);

            x += `<div class="studentlist-header">
            <div class="slno-area">No</div>
            <div class="rollno-area">Roll No</div>
            <div class="name-area">Name</div>
            <div class="year-area">Year</div>
            <div class="month-area">Month</div>
            <div class="course-area">Course</div>
            <div class="present-days-area">Present Days</div>
            <div class="total-days-area">Total Days</div>
            <div class="percentage-area">Percentage</div>
          </div>`;
                //let i=0;
                for(let i=0;i<studentList.length;i++){
                    let cs=studentList[i];
                   
                    //we want different color for checked and unchecked row
                    x += `<div class="studentdetails" id="student${cs['id']}">
                        <div class="slno-area">${(i + 1)}</div>
                        <div class="rollno-area">${cs['Roll_No']}</div>
                        <div class="name-area">${cs['Name']}</div>
                        <div class="year-area">${cs['Year']}</div>
                        <div class="month-area">${cs['Month']}</div>
                        <div class="course-area">${cs['Course']}</div>
                        <div class="present-days-area">${cs['Present_Days']}</div>
                        <div class="total-days-area">${cs['Total_Days']}</div>
                        <div class="percentage-area">${cs['Percentage']}</div>
                    </div>`;
                }
                /*x=x+`<div class="reportsection">
                        <button id="btnReport">REPORT</button>
                    </div>
                    <div id="divReport"></div>`;*/
            return x;
        }


        function fetchAttendanceList(sessionid,month,year){
            //make an ajax call and get the data from DB
            $.ajax({
                url:"ajaxhandler/adminAjax.php",
                type:"POST",
                dataType:"json",
                data:{sessionid:sessionid,month:month,year:year,action:"getAttendanceList"},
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

        //$("#classlist-area").html(``);
        //$("#classdetailsarea").html(``);
        //$("#studentlist-area").html(``);

        let si=$("#ddlclass").val();
        if(si!==-1){
            let sessionid=si;
            //let facid= $("#hiddenFacId").val();
            getMonthForEachSession(sessionid);
        }
    });
    $(document).on("click",".classcard",function(e){
        //what is the underlyning object
       let s= $(this).data('classobject');
       let classObject = JSON.parse(decodeURIComponent(s));
       
        //remember the month
       //$("#hiddenSelectedCourseId").val(classObject['id']);
        
      let x= getClassdetailsAreaHTML(classObject);
      $("#classdetailsarea").html(x);
      //now fill the student list
      //for session and course
      let sessionid = $("#ddlclass").val();
      //alert(sessionid);
      let month=classObject['month'];
      let year= classObject['year'];
      //let facid= $("#hiddenFacId").val();
      //let ondate=$("#dtpondate").val();
      if(sessionid!=-1){
        //here we want to fetch the student list along with the atteandance
        //on current date. for that we also have to pass facid and ondate to the following function
        fetchAttendanceList(sessionid,month,year);
      }
     
    });
});