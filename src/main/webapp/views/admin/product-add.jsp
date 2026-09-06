<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Thêm sản phẩm</title></head>
<body>
    <h2>Thêm sản phẩm mới</h2>
    <form action="<c:url value='/admin/product/insert'/>" method="post" enctype="multipart/form-data">
        <label>Tên sản phẩm:</label><br><input type="text" name="productname" required style="width:300px;"><br><br>
        <label>Giá:</label><br><input type="number" step="0.01" name="price" required><br><br>
        <label>Tồn kho:</label><br><input type="number" name="stock" required><br><br>
        <label>Danh mục:</label><br>
        <select name="categoryId">
            <c:forEach items="${listCategory}" var="c">
                <option value="${c.categoryId}">${c.categoryname}</option>
            </c:forEach>
        </select><br><br>
        <label>Link ảnh online (URL):</label><br><input type="text" name="images" style="width:300px;"><br><br>
        <label>Hoặc chọn file ảnh tải lên:</label><br><input type="file" name="images1"><br><br>
        <label>Mô tả:</label><br><textarea name="description" rows="4" cols="40"></textarea><br><br>
        <input type="submit" value="Lưu sản phẩm">
        <a href="<c:url value='/admin/products'/>">Quay lại danh sách</a>
    </form>
</body>
</html>