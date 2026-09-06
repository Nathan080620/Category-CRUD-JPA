<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Sửa sản phẩm</title></head>
<body>
    <h2>Chỉnh sửa sản phẩm</h2>
    <form action="<c:url value='/admin/product/update'/>" method="post" enctype="multipart/form-data">
        <input type="hidden" name="productid" value="${product.productId}">
        <label>Tên sản phẩm:</label><br><input type="text" name="productname" value="${product.productName}" required style="width:300px;"><br><br>
        <label>Giá:</label><br><input type="number" step="0.01" name="price" value="${product.price}" required><br><br>
        <label>Tồn kho:</label><br><input type="number" name="stock" value="${product.stock}" required><br><br>
        <label>Danh mục:</label><br>
        <select name="categoryId">
            <c:forEach items="${listCategory}" var="c">
                <option value="${c.categoryId}" ${product.category.categoryId == c.categoryId ? 'selected' : ''}>${c.categoryname}</option>
            </c:forEach>
        </select><br><br>
        <label>Link ảnh online:</label><br><input type="text" name="images" value="${product.images}" style="width:300px;"><br><br>
        <label>Ảnh hiện tại:</label><br>
        <c:choose>
            <c:when test="${product.images != null && product.images.startsWith('http')}">
                <img height="80" width="100" src="${product.images}" />
            </c:when>
            <c:otherwise>
                <img height="80" width="100" src="<c:url value='/image?fname=${product.images}'/>" />
            </c:otherwise>
        </c:choose><br><br>
        <label>Chọn ảnh mới thay thế:</label><br><input type="file" name="images1"><br><br>
        <label>Mô tả:</label><br><textarea name="description" rows="4" cols="40">${product.description}</textarea><br><br>
        <input type="submit" value="Cập nhật">
        <a href="<c:url value='/admin/products'/>">Quay lại danh sách</a>
    </form>
</body>
</html>