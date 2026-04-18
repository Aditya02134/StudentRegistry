<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
<title>Add Student</title>

<style>
body {
    font-family: Arial;
    background: #eef2f3;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: white;
    padding: 30px;
    border-radius: 10px;
    width: 300px;
}

input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
}

button {
    width: 100%;
    padding: 10px;
    background: green;
    color: white;
}
</style>

</head>

<body>

<div class="container">
<h2>Add Student</h2>

<form action="addStudent" method="post">
    <input type="text" name="name" placeholder="Name" required>
    <input type="text" name="course" placeholder="Course" required>
    <input type="number" name="marks" placeholder="Marks" required>

    <button type="submit">Add Student</button>
</form>

</div>

</body>
</html>