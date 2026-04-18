<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>Edit Student</title>

<style>
body { font-family: Arial; background:#eef2f3; text-align:center; }
.container { background:white; padding:20px; margin:50px auto; width:300px; }
input { width:100%; padding:8px; margin:10px 0; }
button { background:green; color:white; padding:10px; width:100%; }
</style>

</head>
<body>

<div class="container">
<h2>Edit Student</h2>

<form action="update" method="post">

<input type="hidden" name="id" value="<%= request.getAttribute("id") %>">

<input type="text" name="name" value="<%= request.getAttribute("name") %>">

<input type="text" name="course" value="<%= request.getAttribute("course") %>">

<input type="number" name="marks" value="<%= request.getAttribute("marks") %>">

<button type="submit">Update</button>

</form>
</div>

</body>
</html>