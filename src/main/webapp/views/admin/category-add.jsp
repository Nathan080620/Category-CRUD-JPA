<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm Danh Mục</title>
</head>
<body>
    <h2>Thêm Danh Mục Mới</h2>
    <form action="<c:url value='/admin/category/insert'/>" method="post" enctype="multipart/form-data">
        <label>Tên danh mục:</label><br>
        <input type="text" name="categoryname" required style="width: 300px; padding: 5px;"><br><br>
        
        <label>Link ảnh online (URL):</label><br>
        <input type="text" name="images" placeholder="https://..." style="width: 300px; padding: 5px;"><br><br>
        
        <label>Hoặc Tải ảnh lên từ máy:</label><br>
        <input type="file" name="images1"><br><br>
        
        <label>Trạng thái:</label><br>
        <input type="radio" id="ston" name="status" value="1" checked>
        <label for="ston">Hoạt động</label>
        <input type="radio" id="stoff" name="status" value="0">
        <label for="stoff">Khóa</label><br><br>
        
        <input type="submit" value="Lưu dữ liệu" style="padding: 6px 15px; cursor: pointer;">
        <a href="<c:url value='/admin/categories'/>">Quay lại danh sách</a>
    </form>
</body>
</html>