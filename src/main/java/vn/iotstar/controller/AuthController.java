package vn.iotstar.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;
import vn.iotstar.service.impl.UserServiceImpl;
import vn.iotstar.util.EmailUtil;

@WebServlet(urlPatterns = {"/login", "/register", "/verify-otp", "/forgot-password", "/logout"})
public class AuthController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IUserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String url = req.getRequestURI();
        if (url.contains("/login")) {
            req.getRequestDispatcher("/views/auth/login.jsp").forward(req, resp);
        } else if (url.contains("/register")) {
            req.getRequestDispatcher("/views/auth/register.jsp").forward(req, resp);
        } else if (url.contains("/verify-otp")) {
            req.getRequestDispatcher("/views/auth/verify-otp.jsp").forward(req, resp);
        } else if (url.contains("/forgot-password")) {
            req.getRequestDispatcher("/views/auth/forgot-password.jsp").forward(req, resp);
        } else if (url.contains("/logout")) {
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(req.getContextPath() + "/login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String url = req.getRequestURI();
        req.setCharacterEncoding("UTF-8");

        if (url.contains("/register")) {
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            String email = req.getParameter("email");
            String fullname = req.getParameter("fullname");
            String phone = req.getParameter("phone");

            User user = new User();
            user.setUsername(username);
            user.setPassword(password);
            user.setEmail(email);
            user.setFullname(fullname);
            user.setPhone(phone);

            try {
                userService.register(user);
                // Lưu email vào session để sang trang nhập OTP xác thực
                req.getSession().setAttribute("emailVerify", email);
                resp.sendRedirect(req.getContextPath() + "/verify-otp");
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("error", "Đăng ký thất bại (Username hoặc Email đã tồn tại)");
                req.getRequestDispatcher("/views/auth/register.jsp").forward(req, resp);
            }
        } else if (url.contains("/verify-otp")) {
            String email = (String) req.getSession().getAttribute("emailVerify");
            String code = req.getParameter("code");

            boolean check = userService.verifyAccount(email, code);
            if (check) {
                resp.sendRedirect(req.getContextPath() + "/login");
            } else {
                req.setAttribute("error", "Mã OTP không chính xác hoặc đã hết hạn!");
                req.getRequestDispatcher("/views/auth/verify-otp.jsp").forward(req, resp);
            }
        } else if (url.contains("/login")) {
            String username = req.getParameter("username");
            String password = req.getParameter("password");

            User user = userService.login(username, password);
            if (user != null) {
                HttpSession session = req.getSession();
                session.setAttribute("account", user);
                resp.sendRedirect(req.getContextPath() + "/admin/categories"); // Hoặc trang chủ
            } else {
                req.setAttribute("error", "Sai tài khoản, mật khẩu hoặc tài khoản chưa kích hoạt OTP!");
                req.getRequestDispatcher("/views/auth/login.jsp").forward(req, resp);
            }
        } else if (url.contains("/forgot-password")) {
            String email = req.getParameter("email");
            User user = userService.findByEmail(email);
            if (user != null) {
                String newOtp = EmailUtil.generateOTP();
                userService.updatePassword(email, newOtp); // Tạm thời đổi mk thành OTP mới hoặc gửi OTP reset
                EmailUtil.sendEmail(email, "Khôi phục mật khẩu", "Mật khẩu mới của bạn là: " + newOtp);
                req.setAttribute("message", "Mật khẩu mới đã được gửi qua email của bạn!");
            } else {
                req.setAttribute("error", "Email này không tồn tại trong hệ thống!");
            }
            req.getRequestDispatcher("/views/auth/forgot-password.jsp").forward(req, resp);
        }
    }
}