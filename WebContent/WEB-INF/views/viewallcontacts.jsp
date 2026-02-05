<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>  
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<c:set var="count" value="1" scope="page" />

<t:genericpage>
    <jsp:attribute name="header">
   
    </jsp:attribute>
    
    <jsp:attribute name="footer">
   
    </jsp:attribute>
    <jsp:body>
    
    
   <div class="container" style="padding-bottom: 15%;">
  <h2>Contacts List </h2>
  <!--   <p>View,Update and Delete Contacts </p> -->
    
  <table class="table"  >
  <thead>
      <tr>
        <th>Sl No.</th>
        <th>Name</th>
       <th>Date of Birth</th>
       <th>Phone No.</th>
       <th>Email Id</th>
       <!--  <th>Address</th> -->
       <th>Options</th>
      </tr>
    </thead> 
   <c:forEach var="ls" items="${list}"> 
    
   <tr>  
   <td>${count}</td>  
   <td>${ls.cname}</td>  
   <td>  <fmt:formatDate value="${ls.dateofb}" pattern="dd MMM yyyy"/></td>
    <td>${ls.phone}</td>
     <td>${ls.emailid}</td>
     <!--   <td>${ls.addres}</td> -->  
    <td>
      <a href="${pageContext.request.contextPath}/editcontact/${ls.cid}" class="btn btn-info btn-sm" role="button">Edit</a>
      <a href="${pageContext.request.contextPath}/viewcontact/${ls.cid}" class="btn btn-warning btn-sm" role="button">View</a>
      <a href="${pageContext.request.contextPath}/deletecontact/${ls.cid}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this contact  ?');" role="button">Delete</a>
      </td>
   </tr>  
   <c:set var="count" value="${count + 1}" scope="page"/>
   </c:forEach>  
   </table>   
    </div>    
 </jsp:body>
</t:genericpage>
  
       	  <script>
$(document).ready(function(){
     
	
	var a =	$(".navbar-nav").find(".active").removeClass("active");
	       
  });
  </script>