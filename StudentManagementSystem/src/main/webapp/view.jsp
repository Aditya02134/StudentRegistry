<%@ page import="java.util.*" %>
<html>
<head>
<title>Student List</title>

<style>
body { font-family: Arial; background:#f0f2f5; }
h2 { text-align:center; }

table {
    width: 80%;
    margin: auto;
    border-collapse: collapse;
    background: white;
}

th, td {
    padding: 10px;
    border: 1px solid #ccc;
    text-align: center;
}

th { background: black; color: white; }

a {
    padding: 5px 10px;
    color: white;
    text-decoration: none;
    border-radius: 5px;
}

.edit { background: orange; }
.delete { background: red; }

.add-btn {
    display: block;
    width: 200px;
    margin: 20px auto;
    background: green;
    text-align: center;
    padding: 10px;
    color: white;
}
</style>

</head>

<body>

<h2>Student List</h2>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Course</th>
    <th>Marks</th>
    <th>Edit</th>
    <th>Delete</th>
</tr>

<%
List<String[]> list = (List<String[]>) request.getAttribute("studentList");

if (list != null) {
    for (String[] s : list) {
%>

<tr>
    <td><%= s[0] %></td>
    <td><%= s[1] %></td>
    <td><%= s[2] %></td>
    <td><%= s[3] %></td>

    <td><a href="edit?id=<%= s[0] %>" class="edit">Edit</a></td>
    <td><a href="delete?id=<%= s[0] %>" class="delete"
           onclick="return confirm('Delete student?')">Delete</a></td>
</tr>

<%
    }
}
%>

</table>

<a href="addStudent.jsp" class="add-btn">Add New Student</a>

</body>
</html>