<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng ký</title>
</head>
<body>
    <h2>Đăng ký tài khoản</h2>
    <c:if test="${error != null}">
        <p style="color: red;">${error}</p>
    </c:if>
    <form action="<c:url value='/register'/>" method="post">
        <label>Username:</label><br><input type="text" name="username" required><br><br>
        <label>Password:</label><br><input type="password" name="password" required><br><br>
        <label>Email:</label><br><input type="email" name="email" required><br><br>
        <label>Họ và tên:</label><br><input type="text" name="fullname"><br><br>
        <label>Số điện thoại:</label><br><input type="text" name="phone"><br><br>
        <input type="submit" value="Đăng ký & Nhận mã OTP">
    </form>
    <br><a href="<c:url value='/login'/>">Đã có tài khoản? Đăng nhập</a>
</body>
</html>