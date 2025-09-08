<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
         pageEncoding="ISO-8859-1" %>
<%@ page import="model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>User Profile</title>
</head>
<body>

<%
    // Get user object from session
    User user = (User) session.getAttribute("session_user");
    if (user == null) {
%>
        <h2 style="color:red;">No user found in session. Please login again.</h2>
        <a href="login">Go to Login</a>
<%
    } else {
%>
        <h2>Welcome</h2>
        <h3>Name: <%= user.getName() %></h3>
        <h3>Email: <%= user.getEmail() %></h3>
        <h3>City: <%= user.getCity() %></h3>

        <a href="logout">Logout</a>
<%
    }
%>

</body>
</html>
