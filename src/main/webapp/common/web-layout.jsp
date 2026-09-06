<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="decorator" uri="http://www.opensymphony.com/sitemesh/decorator" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><decorator:title default="Website"/></title>
    <!-- Bootstrap 5 CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <decorator:head/>
</head>
<body>
    <!-- Header chung -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="<c:url value='/home'/>">ShopIoT</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/home'/>">Trang chủ</a></li>
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/product'/>">Sản phẩm</a></li>
                    <c:if test="${sessionScope.account != null}">
                        <li class="nav-item"><a class="nav-link" href="<c:url value='/profile'/>">Hồ sơ (${sessionScope.account.fullname})</a></li>
                        <li class="nav-item"><a class="nav-link" href="<c:url value='/logout'/>">Đăng xuất</a></li>
                    </c:if>
                    <c:if test="${sessionScope.account == null}">
                        <li class="nav-item"><a class="nav-link" href="<c:url value='/login'/>">Đăng nhập</a></li>
                    </c:if>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Nội dung thay đổi của từng trang con -->
    <div class="container">
        <decorator:body/>
    </div>

    <!-- Footer chung -->
    <footer class="text-center mt-5 py-4 bg-light border-top">
        <p>&copy; 2026 - Phát triển ứng dụng Web - HCMUTE</p>
    </footer>

    <!-- Bootstrap 5 JS CDN -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>