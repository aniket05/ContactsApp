<%@tag description="Overall Page template" pageEncoding="UTF-8"%>
<%@attribute name="header" fragment="true" %>
<%@attribute name="footer" fragment="true" %>
<% 
 
String uname = (String) session.getAttribute("username");
if(uname == null)
{
	 response.sendRedirect(request.getContextPath()+"/");
		
	
}


%>
<!DOCTYPE html>
<html lang="en">
 <head>
  <title>Main Application page</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/jquery-ui.css">
  <script src="<%= request.getContextPath() %>/assets/js/jquery.min.js"></script>
  <script src="<%= request.getContextPath() %>/assets/js/bootstrap.min.js"></script> 
 <script src="<%= request.getContextPath() %>/assets/js/jquery-ui.min.js"></script> 
</head>
<body style="min-height:100%; ">
    <div id="pageheader">
   
   
		   <nav class="navbar navbar-inverse">
		  <div class="container-fluid">
		    <div class="navbar-header">
		      <a class="navbar-brand" href="#">Contacts App</a>
		    </div>
		    <ul class="nav navbar-nav">
		      <li class="active"><a href="<%= request.getContextPath() %>/mainmenu?username=<%= session.getAttribute("username") %>">Home</a></li>
		       <li>
		      
					      <div class="dropdown">
							    <button class="btn btn-default dropdown-toggle" style="margin-top: 9%;" type="button" data-toggle="dropdown">Contacts 
							    <span class="caret"></span></button>
							    <ul class="dropdown-menu">
							      <li><a tabindex="-1" href="<%= request.getContextPath() %>/contactsadd">Add New Contact </a></li>
							       <li><a tabindex="-1" href="<%= request.getContextPath() %>/viewcontactlist">All Contacts View </a></li>
							    <li><a tabindex="-1" href="<%= request.getContextPath() %>/searchcontact">Search Contact </a></li>
							    <!--  <li><a tabindex="-1" href="#">CSS</a></li> --> 
					     	</ul></div>
		      </li>
		      
		     <!--   <li><a href="#">Page 1</a></li>
		      <li><a href="welcome.html">Page 2</a></li> -->
		     
		    </ul>
		    <ul class="nav navbar-nav navbar-right"> 
		      <li><a href="<%= request.getContextPath() %>/logout" style="font-size: 20px;"><span class="glyphicon"></span> Logout</a></li>
		    </ul>
		  </div>
		</nav>
  
   
      <jsp:invoke fragment="header"/>
    </div>
    <div id="body">
      <jsp:doBody/>
    </div>
    <div id="pagefooter">
      <jsp:invoke fragment="footer"/>
      
      <div class="container main">
      <div id="copyright">Copyright 2017, Dream Web inc.</div>
       </div>
    </div>
  </body>
</html>
