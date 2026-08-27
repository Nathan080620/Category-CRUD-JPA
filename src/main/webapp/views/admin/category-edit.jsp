<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chỉnh Sửa Danh Mục</title>
</head>
<body>
    <h2>Chỉnh Sửa Danh Mục</h2>
    <form action="<c:url value='/admin/category/update'/>" method="post" enctype="multipart/form-data">
        <input type="hidden" name="categoryid" value="${cate.categoryId}">
        
        <label>Tên danh mục:</label><br>
        <input type="text" name="categoryname" value="${cate.categoryname}" required style="width: 300px; padding: 5px;"><br><br>
        
        <label>Link ảnh online (URL):</label><br>
        <input type="text" name="images" value="${cate.images}" style="width: 300px; padding: 5px;"><br><br>
        
        <label>Ảnh hiện tại:</label><br>
        <c:choose>
            <c:when test="${cate.images != null && cate.images.startsWith('http')}">
                <img height="80" width="120" src="${cate.images}" alt="current" />
            </c:when>
            <c:otherwise>
                <img height="80" width="120" src="<c:url value='/image?fname=${cate.images}'/>" alt="current" />
            </c:otherwise>
        </c:choose>
        <br><br>
        
        <label>Chọn ảnh mới thay thế:</label><br>
        <input type="file" name="images1"><br><br>
        
        <label>Trạng thái:</label><br>
        <input type="radio" id="ston" name="status" value="1" ${cate.status == 1 ? 'checked' : ''}>
        <label for="ston">Hoạt động</label>
        <input type="radio" id="stoff" name="status" value="0" ${cate.status != 1 ? 'checked' : ''}>
        <label for="stoff">Khóa</label><br><br>
        
        <input type="submit" value="Cập nhật" style="padding: 6px 15px; cursor: pointer;">
        <a href="<c:url value='/admin/categories'/>">Quay lại danh sách</a>
    </form>
</body>
</html>