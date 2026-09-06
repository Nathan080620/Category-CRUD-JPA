package vn.iotstar.dao;

import java.util.List;
import vn.iotstar.entity.Product;

public interface IProductDao {
    void insert(Product product);
    void update(Product product);
    void delete(int id) throws Exception;
    Product findById(int id);
    List<Product> findAll();
    List<Product> findNewest(int limit); // Lấy danh sách sản phẩm mới nhất
    List<Product> findAll(int page, int pagesize); // Phân trang
    int count();
}