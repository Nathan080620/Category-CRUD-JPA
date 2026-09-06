<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Danh sách sản phẩm</title></head>
<body>
    <h1>Tất cả sản phẩm</h1>
    <a href="<c:url value='/home'/>">Về trang chủ</a>
    <hr>
    <div style="display: flex; flex-wrap: wrap; gap: 20px;">
        <c:forEach items="${products}" var="p">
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
    <br>
    <div>
        <c:forEach begin="1" end="${totalPages}" var="i">
            <a href="<c:url value='/product?page=${i}'/>" style="padding: 5px 10px; margin-right: 5px; border: 1px solid #000; text-decoration: none; ${currentPage == i ? 'background: #007bff; color: white;' : ''}">${i}</a>
        </c:forEach>
    </div>
</body>
</html>