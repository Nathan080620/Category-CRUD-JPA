package vn.iotstar.service.impl;

import vn.iotstar.dao.IUserDao;
import vn.iotstar.dao.impl.UserDaoImpl;
import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;
import vn.iotstar.util.EmailUtil;

public class UserServiceImpl implements IUserService {
    private IUserDao userDao = new UserDaoImpl();

    @Override
    public void register(User user) {
        String otp = EmailUtil.generateOTP();
        user.setCode(otp);
        user.setEnable(false); // Chưa kích hoạt cho đến khi nhập OTP đúng
        user.setRoleid(2);     // Mặc định role User
        userDao.insert(user);
        
        // Gửi email OTP
        String subject = "Mã xác thực tài khoản (OTP)";
        String message = "Chào " + user.getFullname() + ",\n\nMã OTP kích hoạt tài khoản của bạn là: " + otp;
        EmailUtil.sendEmail(user.getEmail(), subject, message);
    }

    @Override
    public boolean verifyAccount(String email, String code) {
        User user = userDao.findByEmail(email);
        if (user != null && user.getCode() != null && user.getCode().equals(code)) {
            user.setEnable(true);
            user.setCode(null); // Xóa mã OTP sau khi dùng xong
            userDao.update(user);
            return true;
        }
        return false;
    }

    
    @Override
    public void updateUser(User user) {
        userDao.update(user);
    }
    
    @Override
    public User login(String username, String password) {
        User user = userDao.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            if (user.isEnable()) {
                return user; // Đăng nhập thành công và đã kích hoạt
            }
        }
        return null;
    }

    @Override
    public void updatePassword(String email, String newPassword) {
        User user = userDao.findByEmail(email);
        if (user != null) {
            user.setPassword(newPassword);
            userDao.update(user);
        }
    }

    @Override
    public User findByEmail(String email) {
        return userDao.findByEmail(email);
    }

    @Override
    public User findByUsername(String username) {
        return userDao.findByUsername(username);
    }
}