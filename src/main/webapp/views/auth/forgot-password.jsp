<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quên mật khẩu</title>
</head>
<body>
    <h2>Khôi phục mật khẩu</h2>
    <c:if test="${error != null}"><p style="color: red;">${error}</p></c:if>
    <c:if test="${message != null}"><p style="color: green;">${message}</p></c:if>
    <form action="<c:url value='/forgot-password'/>" method="post">
        <label>Nhập email của bạn:</label><br>
        <input type="email" name="email" required><br><br>
        <input type="submit" value="Gửi mật khẩu mới">
    </form>
    <br><a href="<c:url value='/login'/>">Quay lại đăng nhập</a>
</body>
</html>