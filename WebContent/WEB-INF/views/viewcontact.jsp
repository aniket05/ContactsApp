<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%> 
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:genericpage>
    <jsp:attribute name="header">
   
    </jsp:attribute>
    
    <jsp:attribute name="footer">
   
    </jsp:attribute>
    <jsp:body>
    
    
	<div class="container" style="padding-top: 1%;width: 40%;padding-bottom: 50px">
			 <div class="form-group">
			 <h2> Contact Info: </h2>
			 </div>
		  <div class="form-group">
		    <label> Name:</label>
		
		  <sapn> ${contactobj.cname} </sapn>
		  </div>
		  <div class="form-group">
		    <label>Email Id:</label>
		     <sapn> ${contactobj.emailid} </sapn> 
		 
		  </div>
		   <div class="form-group">
		    <label>Phone:</label>
		    <sapn> ${contactobj.phone} </sapn> 
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		   <div class="form-group">
		    <label>Date of Birth:</label>
		    <sapn> <fmt:formatDate value="${contactobj.dateofb}" pattern="dd MMM yyyy"/> </sapn> 
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		  
		  <div class="form-group">
		    <label>Address:</label>
		     <sapn> ${contactobj.addres} </sapn> 
		 	<!--   </br>  <span style="color:red;"></span>-->
		  </div>
		  <a href="${pageContext.request.contextPath}/viewcontactlist/" class="btn btn-warning btn-sm" role="button">Back </a>
		    
		  <script>
$(document).ready(function(){


	
	   
var a =	$(".navbar-nav").find(".active").removeClass("active");




	
});

</script>
      </div>    
    </jsp:body>
</t:genericpage>
