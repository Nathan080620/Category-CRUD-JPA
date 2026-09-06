package vn.iotstar.entity;

import java.io.Serializable;
import jakarta.persistence.*;

@Entity
@Table(name = "users")
public class User implements Serializable {
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(unique = true, nullable = false, length = 50)
    private String username;

    @Column(nullable = false, length = 100)
    private String password;

    @Column(unique = true, nullable = false, length = 100)
    private String email;

    @Column(length = 10)
    private String phone;

    @Column(name = "fullname", columnDefinition = "NVARCHAR(255)")
    private String fullname;

    private int roleid;
    private boolean isEnable;
    private String code;
    
    @Column(columnDefinition = "NVARCHAR(255)")
    private String images; // Thêm trường lưu ảnh đại diện

    public User() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getFullname() { return fullname; }
    public void setFullname(String fullname) { this.fullname = fullname; }
    public int getRoleid() { return roleid; }
    public void setRoleid(int roleid) { this.roleid = roleid; }
    public boolean isEnable() { return isEnable; }
    public void setEnable(boolean enable) { isEnable = enable; }
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    public String getImages() { return images; }
    public void setImages(String images) { this.images = images; }
}