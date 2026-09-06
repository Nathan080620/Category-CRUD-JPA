package vn.iotstar.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;
import vn.iotstar.entity.Category;
import vn.iotstar.entity.Product;
import vn.iotstar.service.ICategoryService;
import vn.iotstar.service.IProductService;
import vn.iotstar.service.impl.CategoryServiceImpl;
import vn.iotstar.service.impl.ProductServiceImpl;
import vn.iotstar.util.constants;

@MultipartConfig
@WebServlet(urlPatterns = {
    "/admin/products", "/admin/product/add", "/admin/product/insert",
    "/admin/product/edit", "/admin/product/update", "/admin/product/delete",
    "/product", "/product/detail", "/home"
})
public class ProductController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductServiceImpl();
    private ICategoryService categoryService = new CategoryServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String url = req.getRequestURI();
        
        if (url.contains("/admin/products")) {
            List<Product> list = productService.findAll();
            req.setAttribute("listProduct", list);
            req.getRequestDispatcher("/views/admin/product-list.jsp").forward(req, resp);
        } else if (url.contains("/admin/product/add")) {
            List<Category> listCategories = categoryService.findAll();
            req.setAttribute("listCategory", listCategories);
            req.getRequestDispatcher("/views/admin/product-add.jsp").forward(req, resp);
        } else if (url.contains("/admin/product/edit")) {
            int id = Integer.parseInt(req.getParameter("id"));
            Product product = productService.findById(id);
            List<Category> listCategories = categoryService.findAll();
            req.setAttribute("product", product);
            req.setAttribute("listCategory", listCategories);
            req.getRequestDispatcher("/views/admin/product-edit.jsp").forward(req, resp);
        } else if (url.contains("/admin/product/delete")) {
            int id = Integer.parseInt(req.getParameter("id"));
            productService.delete(id);
            resp.sendRedirect(req.getContextPath() + "/admin/products");
        } else if (url.contains("/home")) {
            // Hiển thị 10 sản phẩm mới nhất lên trang chủ
            List<Product> newestProducts = productService.findNewest(10);
            req.setAttribute("newestProducts", newestProducts);
            req.getRequestDispatcher("/views/web/home.jsp").forward(req, resp);
        } else if (url.contains("/product/detail")) {
            int id = Integer.parseInt(req.getParameter("id"));
            Product product = productService.findById(id);
            req.setAttribute("product", product);
            req.getRequestDispatcher("/views/web/product-detail.jsp").forward(req, resp);
        } else if (url.contains("/product")) {
            // Phân trang 6 sản phẩm/trang tại URL /product
            int page = 0;
            int pagesize = 6;
            String pageStr = req.getParameter("page");
            if (pageStr != null) {
                page = Integer.parseInt(pageStr);
                if (page > 0) page = page - 1; // Index trang bắt đầu từ 0
            }
            List<Product> products = productService.findAll(page, pagesize);
            int totalCount = productService.count();
            int totalPages = (int) Math.ceil((double) totalCount / pagesize);

            req.setAttribute("products", products);
            req.setAttribute("currentPage", page + 1);
            req.setAttribute("totalPages", totalPages);
            req.getRequestDispatcher("/views/web/product-list.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String url = req.getRequestURI();
        req.setCharacterEncoding("UTF-8");

        if (url.contains("/admin/product/insert")) {
            String productName = req.getParameter("productname");
            double price = Double.parseDouble(req.getParameter("price"));
            int stock = Integer.parseInt(req.getParameter("stock"));
            String description = req.getParameter("description");
            int categoryId = Integer.parseInt(req.getParameter("categoryId"));
            String images = req.getParameter("images");

            Product product = new Product();
            product.setProductName(productName);
            product.setPrice(price);
            product.setStock(stock);
            product.setDescription(description);
            product.setCategory(categoryService.findById(categoryId));

            // Xử lý upload file hình ảnh Multipart
            String fname = "";
            String uploadPath = constants.DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            try {
                Part part = req.getPart("images1");
                if (part != null && part.getSize() > 0) {
                    String filename = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    String ext = filename.substring(filename.lastIndexOf(".") + 1);
                    fname = System.currentTimeMillis() + "." + ext;
                    part.write(uploadPath + "/" + fname);
                    product.setImages(fname);
                } else if (images != null && !images.isEmpty()) {
                    product.setImages(images);
                } else {
                    product.setImages("default.png");
                }
            } catch (FileNotFoundException fne) {
                fne.printStackTrace();
            }

            productService.insert(product);
            resp.sendRedirect(req.getContextPath() + "/admin/products");

        } else if (url.contains("/admin/product/update")) {
            int productId = Integer.parseInt(req.getParameter("productid"));
            String productName = req.getParameter("productname");
            double price = Double.parseDouble(req.getParameter("price"));
            int stock = Integer.parseInt(req.getParameter("stock"));
            String description = req.getParameter("description");
            int categoryId = Integer.parseInt(req.getParameter("categoryId"));
            String images = req.getParameter("images");

            Product product = productService.findById(productId);
            String fileold = product.getImages();

            product.setProductName(productName);
            product.setPrice(price);
            product.setStock(stock);
            product.setDescription(description);
            product.setCategory(categoryService.findById(categoryId));

            String fname = "";
            String uploadPath = constants.DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            try {
                Part part = req.getPart("images1");
                if (part != null && part.getSize() > 0) {
                    String filename = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    String ext = filename.substring(filename.lastIndexOf(".") + 1);
                    fname = System.currentTimeMillis() + "." + ext;
                    part.write(uploadPath + "/" + fname);
                    product.setImages(fname);
                } else if (images != null && !images.isEmpty()) {
                    product.setImages(images);
                } else {
                    product.setImages(fileold);
                }
            } catch (FileNotFoundException fne) {
                fne.printStackTrace();
            }

            productService.update(product);
            resp.sendRedirect(req.getContextPath() + "/admin/products");
        }
    }
}