<!DOCTYPE html>
<html lang="en">
<head>
  <title>Contact Management</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="assets/css/bootstrap.min.css">
  <script src="assets/js/jquery.min.js"></script>
  <script src="assets/js/bootstrap.min.js"></script>
  <style>
  
  .form-group {
    margin-bottom: 26px;
  
  }
  h1 {
    text-shadow: 2px 2px 2px #CCCCCC;
    color: #eaaf68;
}
  
  </style>
</head>
<body>
	<h1 align="center">  Manage Your Contacts !  </h1>
	<form action="${pageContext.request.contextPath}/logindo" method="post">
	<div class="container" style="padding-top: 7%;width: 40%;">
	
		  <div class="form-group">
		    <label for="username">User Name:</label>
		    <input type="text" name="uname" class="form-control" id="username">
		  </div>
		  <div class="form-group">
		    <label for="pwd">Password:</label>
		    <input type="password" name="password"  class="form-control" id="pwd">
		 	</br>  <span style="color:red;">${errormessage}</span>
		  </div>
		  <div class="checkbox">
		   <!--  <label><input type="checkbox"> Remember me</label> --> 
		  </div>
		  <button type="submit" class="btn btn-default">Submit</button>
  </div>
</form>
	
	
 <script>
$(document).ready(function(){
   
	
	
	
    });

</script>
</body>
</html>


