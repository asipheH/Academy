<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Learner's Academy - Login</title>

<style>
    *{
        margin:0;
        padding:0;
        box-sizing:border-box;
        font-family:Arial, Helvetica, sans-serif;
    }

    body{
        height:100vh;
        display:flex;
        justify-content:center;
        align-items:center;
    }

    .login-container{
        width:350px;
        background:rgba(255,255,255,0.9);
        padding:30px;
        border-radius:10px;
        box-shadow:0 0 15px rgba(0,0,0,0.3);
    }

    h2{
        text-align:center;
        margin-bottom:20px;
        color:#2c3e50;
    }

    table{
        width:100%;
    }

    td{
        padding:10px 5px;
    }

    input[type="text"],
    input[type="password"]{
        width:100%;
        padding:10px;
        border:1px solid #ccc;
        border-radius:5px;
    }

    input[type="submit"]{
        width:100%;
        padding:10px;
        background:#2e86de;
        color:white;
        border:none;
        border-radius:5px;
        cursor:pointer;
        font-size:16px;
    }

    input[type="submit"]:hover{
        background:#1b4f72;
    }

    .error{
        color:red;
        text-align:center;
        margin-bottom:15px;
    }
</style>

</head>
<body>

<div class="login-container">

    <h2>Administrator Login</h2>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }
    %>

    <form action="${pageContext.request.contextPath}/login" method="post">

        <table>
            <tr>
                <td>Username</td>
            </tr>

            <tr>
                <td>
                    <input type="text" name="username" required>
                </td>
            </tr>

            <tr>
                <td>Password</td>
            </tr>

            <tr>
                <td>
                    <input type="password" name="password" required>
                </td>
            </tr>

            <tr>
                <td>
                    <input type="submit" value="Login">
                </td>
            </tr>
        </table>

    </form>

</div>

</body>
</html>