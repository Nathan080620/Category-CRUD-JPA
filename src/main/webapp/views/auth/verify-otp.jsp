<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Xác thực OTP</title>
</head>
<body>
    <h2>Nhập mã OTP kích hoạt tài khoản</h2>
    <p>Mã OTP đã được gửi về email của bạn.</p>
    <c:if test="${error != null}">
        <p style="color: red;">${error}</p>
    </c:if>
    <form action="<c:url value='/verify-otp'/>" method="post">
        <label>Mã OTP:</label><br>
        <input type="text" name="code" required><br><br>
        <input type="submit" value="Kích hoạt tài khoản">
    </form>
</body>
</html>