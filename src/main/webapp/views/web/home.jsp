<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Trang chủ - 10 Sản phẩm mới nhất</title></head>
<body>
    <h1>Trang Chủ - Sản Phẩm Mới Nhất</h1>
    <a href="<c:url value='/product'/>">Xem tất cả sản phẩm (Phân trang)</a> | 
    <a href="<c:url value='/login'/>">Đăng nhập</a>
    <hr>
    <div style="display: flex; flex-wrap: wrap; gap: 20px;">
        <c:forEach items="${newestProducts}" var="p">
            <div style="border: 1px solid #ccc; padding: 15px; width: 200px; text-align: center;">
                <c:choose>
                    <c:when test="${p.images != null && p.images.startsWith('http')}">
                        <img height="120" width="150" src="${p.images}" /><br>
                    </c:when>
                    <c:otherwise>
                        <img height="120" width="150" src="<c:url value='/image?fname=${p.images}'/>" /><br>
                    </c:otherwise>
                </c:choose>
                <h3><a href="<c:url value='/product/detail?id=${p.productId}'/>">${p.productName}</a></h3>
                <p style="color: red; font-weight: bold;">Giá: ${p.price} VNĐ</p>
            </div>
        </c:forEach>
    </div>
</body>
</html>