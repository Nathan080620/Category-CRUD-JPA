<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><title>Hồ sơ cá nhân</title></head>
<body>
    <div class="row justify-content-center">
        <div class="col-md-6">
            <h2 class="mb-4">Quản lý thông tin cá nhân</h2>
            <c:if test="${message != null}"><div class="alert alert-success">${message}</div></c:if>
            <form action="<c:url value='/profile/update'/>" method="post" enctype="multipart/form-data">
                <div class="mb-3 text-center">
                    <c:choose>
                        <c:when test="${sessionScope.account.images != null && sessionScope.account.images.startsWith('http')}">
                            <img src="${sessionScope.account.images}" class="rounded-circle" width="100" height="100"/>
                        </c:when>
                        <c:when test="${sessionScope.account.images != null}">
                            <img src="<c:url value='/image?fname=${sessionScope.account.images}'/>" class="rounded-circle" width="100" height="100"/>
                        </c:when>
                        <c:otherwise>
                            <img src="https://via.placeholder.com/100" class="rounded-circle" width="100" height="100"/>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="mb-3">
                    <label class="form-label">Username:</label>
                    <input type="text" class="form-control" value="${sessionScope.account.username}" disabled>
                </div>
                <div class="mb-3">
                    <label class="form-label">Email:</label>
                    <input type="text" class="form-control" value="${sessionScope.account.email}" disabled>
                </div>
                <div class="mb-3">
                    <label class="form-label">Họ và tên:</label>
                    <input type="text" class="form-control" name="fullname" value="${sessionScope.account.fullname}" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Số điện thoại:</label>
                    <input type="text" class="form-control" name="phone" value="${sessionScope.account.phone}">
                </div>
                <div class="mb-3">
                    <label class="form-label">Đổi ảnh đại diện:</label>
                    <input type="file" class="form-control" name="images1">
                </div>
                <button type="submit" class="btn btn-primary">Lưu thay đổi</button>
            </form>
        </div>
    </div>
</body>
</html>