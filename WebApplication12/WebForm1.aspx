<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="WebApplication12.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <label>name</label>
    <input  id="name"  />

    <label id="nameval"  style="color:red ; display:none">name is requried</label>
       <br />
    <label>age</label>
    <input id="birthday"  type="date" />
    <p style="display:block"   id="demo">age shows here</p>
     <label id="ageval"  style="color:red; display:none">age is requried</label>
       <br />
    <p>What is your gender?</p>
<input type="radio" name="gender" value="male"/> Male
<input type="radio" name="gender" value="female" /> Female
     <label id="genderval"    style="color:red ; display:none">gender is requried</label>


    <br />
    <label>mobile number</label>
    <input id="mobile"  type="number" />

     <label  id="moblieval"   style="color:red ; display:none">number is requried</label>

       <br />
    <label>qualification</label>
    <input id="qualification" />
     <label id="qualival"    style="color:red ; display:none">qualification is requried</label>
       <br />
    
    <label>address</label>
    <input id="address" />
     <label id="addressval"  style="color:red ; display:none">address is requried</label>




   <table id="myTable" border="1">
   <thead>
      <tr>
         <th>Sr number</th>
         <th>name</th>
         <th>age</th>
         <th>qualification</th>
         <th>address</th>
         <th>gender</th>
         <th>Delete</th>
         <th>Edit</th>
      </tr>
   </thead>
   <tbody>
   </tbody>
</table>


    <button id="save" type="button" onclick="savedata()" >Save</button>

    <script src="Scripts/jquery-3.7.0.js"></script>
    <script>

        var count = 1;


        function savedata()
        {
            var age = ageCount();

            

      

               
            
            var name = $("#name").val();
            var address = $("#address").val();
            var qualification = $("#qualification").val();
            var number = $("#mobile").val();


            var gender = $("input[name='gender']:checked").val();

            if (name==""||name==null)
            {

                $("#nameval").css("display", "block");


            }
            if (address == "" || address == null)
            {
                $("#addressval").css("display", "block");
            }
            if (qualification == "" || qualification == null)
            {
                $("#qualival").css("display", "block");

            }
            if (gender == "" || gender==null)
            {
                $("#genderval").css("display", "block");
            }
            if (age == "" || age==null)
            {
                $("#ageval").css("display", "block");
            }
            if (number == "" || number==null)
            {

                $("#moblieval").css("display", "block");


            }
            var newRow = '<tr id="sr_' + count + '">' +
                '<td>' + count + '</td>' +
                '<td>' + name + '</td>' +
                '<td>' + age.ageY + " year " + age.ageM + " months" + '</td>' +
                '<td>' + qualification + '</td>' +
                '<td>' + address + '</td>' +
                '<td>' + gender + '</td>' +
                '<td><button onclick="dele(' + count + ')">Delete</button></td>' +
                '<td><button onclick="edit(' + count + ')">Edit</button></td>' +
                '</tr>';


            debugger;
            if ((name != "" && name != null) && (age != "" && age != null) && (gender != "" && gender != null) && (address != "" && address != null) && (qualification != "" && qualification!=null))
            {
                $('#myTable tbody').append(newRow);
                count++;
            }

        }





        function dele(count)
        {

            $("#sr_" + count).detach();
            

        }


       







        function ageCount() {

            var now = new Date();                            
            var currentY = now.getFullYear();                
            var currentM = now.getMonth();                   

            var dobget = document.getElementById("birthday").value; 
            var dob = new Date(dobget);                             
            var prevY = dob.getFullYear();                          
            var prevM = dob.getMonth();                             

            var ageY = currentY - prevY;
            var ageM = Math.abs(currentM - prevM);          

            var data = {
                ageY, 
                ageM

            }

            return (data); 
        }






    </script>





</body>
</html>
