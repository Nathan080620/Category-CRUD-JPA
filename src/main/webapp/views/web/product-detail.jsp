<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Chi tiết sản phẩm</title></head>
<body>
    <h1>Chi tiết sản phẩm</h1>
    <a href="<c:url value='/home'/>">Về trang chủ</a> | <a href="<c:url value='/product'/>">Danh sách sản phẩm</a>
    <hr>
    <div>
        <c:choose>
            <c:when test="${product.images != null && product.images.startsWith('http')}">
                <img height="250" width="300" src="${product.images}" />
            </c:when>
            <c:otherwise>
                <img height="250" width="300" src="<c:url value='/image?fname=${product.images}'/>" />
            </c:otherwise>
        </c:choose>
        <h2>${product.productName}</h2>
        <p style="color: red; font-size: 18px; font-weight: bold;">Giá: ${product.price} VNĐ</p>
        <p>Số lượng tồn kho: ${product.stock}</p>
        <p>Danh mục: ${product.category.categoryname}</p>
        <p>Mô tả: ${product.description}</p>
    </div>
</body>
</html>