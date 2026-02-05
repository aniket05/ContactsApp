<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
 <style type="text/css">
 body{background-image: URL(assets/images/roushford.jpg);}
 .main{color: #18a566; }
  </style>
<t:genericpage>
    <jsp:attribute name="header">
      <h1 class="main" align="center">Welcome, ${username} </h1>
    </jsp:attribute>
    
    <jsp:attribute name="footer">
     
    </jsp:attribute>
    <jsp:body>
    <div class="container main">
        <p style="padding-bottom: 40%;">  Simple Contacts Management Application For personal use ,it can save basic information of people ,Developed in springs MVC</p>
        
        </div>
    </jsp:body>
</t:genericpage>
 <%  //= session.getAttribute("username")  %>