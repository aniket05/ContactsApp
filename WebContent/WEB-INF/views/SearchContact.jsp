<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%> 
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:genericpage>
    <jsp:attribute name="header">
   
    </jsp:attribute>
    
    <jsp:attribute name="footer">
   
    </jsp:attribute>
    <jsp:body>
    
    
	<div class="container" style="padding-top: 1%;width: 40%;padding-bottom: 50px">
			
			  <div class="form-group">
			 <div class="row">
			 <table><tr><td>
		    <label for="cname">Search Name:</label></td>
		  <td> <input type="text" name="cname" class="form-control" id="tags"/></td><td style="padding:2%">
		 <input type="button"  class="btn btn-default" value="Show Info" id="sarchclick"/>
		</td> </tr></table>
		  </div></div>
			
			 <div class="form-group">
			 <h2> Contact Info: </h2>
			 </div>
		  <div class="form-group">
		    <label> Name:</label>
		
		  <sapn id="cname">  </sapn>
		  </div>
		  <div class="form-group">
		    <label>Email Id:</label>
		     <sapn id="email">  </sapn> 
		 
		  </div>
		   <div class="form-group">
		    <label>Phone:</label>
		    <sapn id="phone" >  </sapn> 
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		   <div class="form-group">
		    <label >Date of Birth:</label>
		    <sapn id="dob" > </sapn> 
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		  
		  <div class="form-group">
		    <label  >Address:</label>
		     <sapn id="address">  </sapn> 
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		 
		    
		  <script>
$(document).ready(function(){

	 $.ajax({
			type:"GET",
			url:"${pageContext.request.contextPath}/ajax/autoval",
			success:function(result){
				var autoarr = []; 
				var obj  = $.parseJSON(result)
				
				$(obj).each(function(i,v){
					
				autoarr.push(v.cid+'|'+v.cname);	
					
				}) 
				
				//alert(autoarr);
				
				   $( "#tags" ).autocomplete({
		               source: autoarr
		            });
			}	 
		 });
	
	 
	 $("#sarchclick").click(function(){
		 var monthNames = ["January", "February", "March", "April", "May", "June",
		                   "July", "August", "September", "October", "November", "December"
		                 ];

		 
		 
		 var searchval = $("#tags").val(); 
		 if(searchval != ""){
		 
		 var searcharr = searchval.split("|");
		  if(searcharr.length == "2"){
	
		 $.ajax({
				type:"GET",
				url:"${pageContext.request.contextPath}/ajax/searchcontact/"+searcharr[0],
				success:function(result){
					
					//alert(result);
					var obj  = $.parseJSON(result)
					var date = new Date(obj.dateofb);
					//alert((date.getMonth() + 1) + '/' + date.getDate() + '/' +  date.getFullYear());
					var dateformat =   date.getDate() +'-'+ monthNames[(date.getMonth() + 1)]+'-'+ date.getFullYear();
					//alert(dateformat);
					
					$("#cname").html(obj.cname);
					$("#email").html(obj.emailid);
					$("#phone").html(obj.phone);
					$("#dob").html(dateformat);
					$("#address").html(obj.addres);
					
				}	 
			 });
		
		//  alert(searcharr[0]);
		  
		  }else{ $("#tags").val('');   alert("Select Autocomplete Value"); }    } else {alert("Select value from Autocomplete");}
		
	 });
	 
	 
	   
var a =	$(".navbar-nav").find(".active").removeClass("active");




	
});

</script>
      </div>    
    </jsp:body>
</t:genericpage>
