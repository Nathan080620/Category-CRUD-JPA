<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý sản phẩm</title>
    <style>
        table { border-collapse: collapse; width: 100%; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        th { background-color: #f2f2f2; }
        .btn { display: inline-block; padding: 6px 12px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>
    <h2>Danh sách sản phẩm</h2>
    <a href="<c:url value='/admin/product/add'/>" class="btn">+ Thêm sản phẩm mới</a> | 
    <a href="<c:url value='/admin/categories'/>">Quản lý danh mục</a>
    <hr>
    <table>
        <tr>
            <th>STT</th>
            <th>Hình ảnh</th>
            <th>Tên sản phẩm</th>
            <th>Giá</th>
            <th>Tồn kho</th>
            <th>Danh mục</th>
            <th>Thao tác</th>
        </tr>
        <c:forEach items="${listProduct}" var="p" varStatus="STT">
            <tr>
                <td>${STT.index + 1}</td>
                <td>
                    <c:choose>
                        <c:when test="${p.images != null && p.images.startsWith('http')}">
                            <img height="60" width="80" src="${p.images}" />
                        </c:when>
                        <c:otherwise>
                            <img height="60" width="80" src="<c:url value='/image?fname=${p.images}'/>" />
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${p.productName}</td>
                <td>${p.price}</td>
                <td>${p.stock}</td>
                <td>${p.category.categoryname}</td>
                <td>
                    <a href="<c:url value='/admin/product/edit?id=${p.productId}'/>">Sửa</a> | 
                    <a href="<c:url value='/admin/product/delete?id=${p.productId}'/>" onclick="return confirm('Bạn có chắc muốn xóa?');">Xóa</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>