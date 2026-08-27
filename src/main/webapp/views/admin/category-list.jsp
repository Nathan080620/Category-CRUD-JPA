<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Danh Mục</title>
    <style>
        table { border-collapse: collapse; width: 100%; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        th { background-color: #f2f2f2; }
        .btn { display: inline-block; padding: 6px 12px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>
    <h2>Quản lý Danh Mục</h2>
    <a href="<c:url value='/admin/category/add'/>" class="btn">+ Thêm Danh Mục Mới</a>
    <hr>
    
    <table>
        <tr>
            <th>STT</th>
            <th>Hình ảnh</th>
            <th>Tên danh mục</th>
            <th>Trạng thái</th>
            <th>Thao tác</th>
        </tr>
        <c:forEach items="${listcate}" var="cate" varStatus="STT">
            <tr>
                <td>${STT.index + 1}</td>
                <td>
                    <c:choose>
                        <c:when test="${cate.images != null && cate.images.startsWith('http')}">
                            <img height="80" width="120" src="${cate.images}" alt="${cate.categoryname}" />
                        </c:when>
                        <c:otherwise>
                            <img height="80" width="120" src="<c:url value='/image?fname=${cate.images}'/>" alt="${cate.categoryname}" />
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${cate.categoryname}</td>
                <td>
                    <c:choose>
                        <c:when test="${cate.status == 1}">
                            <span style="color: green; font-weight: bold;">Hoạt động</span>
                        </c:when>
                        <c:otherwise>
                            <span style="color: red; font-weight: bold;">Khóa</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <a href="<c:url value='/admin/category/edit?id=${cate.categoryId}'/>">Sửa</a> | 
                    <a href="<c:url value='/admin/category/delete?id=${cate.categoryId}'/>" onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục này?');">Xóa</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>