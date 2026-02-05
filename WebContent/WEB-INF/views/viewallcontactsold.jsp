<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>    
<%@page import="java.util.*"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="beans.Contacts"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:genericpage>
    <jsp:attribute name="header">
   
    </jsp:attribute>
    
    <jsp:attribute name="footer">
   
    </jsp:attribute>
    <jsp:body>
    
    
    
<table border="2" width="70%" cellpadding="2">  
<tr><th>Id</th><th>Name</th><th>Salary</th><th>Designation</th><th>Edit</th><th>Delete</th></tr>  
   <c:forEach var="ls" items="${list}"> 
    
   <tr>  
   <td>${ls.cid}</td>  
   <td>${ls.cname}</td>  
   <td>  <fmt:formatDate value="${ls.dateofb}" pattern="dd MMM yyyy"/></td>
   </tr>  
   </c:forEach>  
   </table>       
 </jsp:body>
</t:genericpage>

 <div class="container">
  <h2>Contacts List </h2>
  <p>View,Update and Delete Contacts </p> 

   <table class="table" >
  <thead>
      <tr>
        <th>id</th>
        <th> name</th>
       <th>date</th>
       <th>Options</th>
      </tr>
    </thead>
    <%  SimpleDateFormat formatter = new SimpleDateFormat("dd MMM yyyy");
     %>
   <%  ArrayList<Contacts> al = (ArrayList)request.getAttribute("list"); 
   Iterator  itr= al.iterator();  
   while(itr.hasNext()){  
	   Contacts st=(Contacts)itr.next();  
	   %> 
      
       <tr>
      
       <td><% out.print(st.getCid()); %></td>
       <td><% out.print(st.getCname()); %></td>
        <td><% 
        String DateString = formatter.format(st.getDateofb());
        out.print(DateString); %></td>
      <td>
      <a href="<%= request.getContextPath() %>/" class="btn btn-info btn-sm" role="button">Edit</a>
      <a href="<%= request.getContextPath() %>/" class="btn btn-warning btn-sm" role="button">View</a>
      <a href="<%= request.getContextPath() %>/" class="btn btn-danger btn-sm" role="button">Delete</a>
      </td>
       </tr>
   <% }  %>
   </table>
   
   </div>
   <div class="container main">
      <div id="copyrightnew" style="margin-top: 25%;" >Copyright 2017, Dream Web inc.</div>
       </div>
       	  <script>
$(document).ready(function(){
     
	
	var a =	$(".navbar-nav").find(".active").removeClass("active");
	        $("#copyright").remove();
  });
  </script>