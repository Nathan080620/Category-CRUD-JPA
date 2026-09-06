<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>
</head>
<body>
    <h2>Đăng nhập hệ thống</h2>
    <c:if test="${error != null}">
        <p style="color: red;">${error}</p>
    </c:if>
    <form action="<c:url value='/login'/>" method="post">
        <label>Username:</label><br>
        <input type="text" name="username" required><br><br>
        <label>Password:</label><br>
        <input type="password" name="password" required><br><br>
        <input type="submit" value="Đăng nhập">
    </form>
    <br>
    <a href="<c:url value='/register'/>">Đăng ký tài khoản</a> | 
    <a href="<c:url value='/forgot-password'/>">Quên mật khẩu?</a>
</body>
</html>