package vn.iotstar.service;

import vn.iotstar.entity.User;

public interface IUserService {
    void register(User user);
    boolean verifyAccount(String email, String code);
    User login(String username, String password);
    void updatePassword(String email, String newPassword);
    User findByEmail(String email);
    User findByUsername(String username);
    void updateUser(User user);
}