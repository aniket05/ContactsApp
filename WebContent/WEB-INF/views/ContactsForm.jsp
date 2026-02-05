<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>  
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:genericpage>
    <jsp:attribute name="header">
   
    </jsp:attribute>
    
    <jsp:attribute name="footer">
   
    </jsp:attribute>
    <jsp:body>
    
    <form:errors path="contacts.*"/>   
       
       <form action="${pageContext.request.contextPath}/savecontacts" method="post">
	<div class="container" style="padding-top: 1%;width: 40%;padding-bottom: 50px">
			 <div class="form-group">
			 <h2>Add Contact: </h2>
			 </div>
		  <div class="form-group">
		    <label for="cname"> Name:</label>
		    <input type="text" name="cname" class="form-control" id="name">
		  </div>
		  <div class="form-group">
		    <label for="emailid">Email Id:</label>
		    <input type="text" name="emailid"  class="form-control" >
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		   <div class="form-group">
		    <label for="phone">Phone:</label>
		    <input type="text" name="phone"  class="form-control" >
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		   <div class="form-group">
		    <label for="dateofb">Date of Birth:</label>
		    <input type="text" name="dateofb"   class="date-picker form-control" >
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		  
		  <div class="form-group">
		    <label for="addres">Address:</label>
		    <textarea  name="addres"  class="form-control" ></textarea>
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		
		  <button type="submit"  class="btn btn-default">Save</button>	  
		  <script>
$(document).ready(function(){
	
	 
	 $(function() {
	     $('.date-picker').datepicker( {
	          changeDay: true,
	         changeMonth: true,
	         changeYear: true,
	        // showButtonPanel: true,
	         yearRange: '1900:' + new Date().getFullYear().toString(),
	         dateFormat: 'dd M yy',
	         onClose: function(dateText, inst) { 
	             $(this).datepicker('setDate', new Date(inst.selectedYear, inst.selectedMonth, inst.selectedDay));
	         }
	     });
	 });

	/*
	 $.ajax({
		type:"GET",
		url:"${pageContext.request.contextPath}/ajax/demo1",
		success:function(result){
			
			alert(result);
		}	 
	 });
	 
	 var fillname ="test123"; 
	 $.ajax({
			type:"GET",
			url:"${pageContext.request.contextPath}/ajax/demo2/"+fillname,
			success:function(result){
				
				alert(result);
			}	 
		 });
	*/
	   
var a =	$(".navbar-nav").find(".active").removeClass("active");




	
});

</script>
      </div>
   </form>
       
    </jsp:body>
</t:genericpage>
