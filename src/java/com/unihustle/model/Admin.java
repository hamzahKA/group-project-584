package com.unihustle.model;

import java.io.Serializable;

/**
 * Model (JavaBean) for table ADMIN.
 */
public class Admin implements Serializable {
    private static final long serialVersionUID = 1L;

    private int adminId;
    private String password;
    private String adminName;
    private String email;

    public Admin() { }

    public int getAdminId() { 
        return adminId; 
    }
    public void setAdminId(int adminId) { 
        this.adminId = adminId; 
    }
    public String getPassword() { 
        return password; 
    }
    public void setPassword(String password) { 
        this.password = password; 
    }
    public String getAdminName() { 
        return adminName; 
    }
    public void setAdminName(String adminName) { 
        this.adminName = adminName; 
    }
    public String getEmail() { 
        return email; 
    }
    public void setEmail(String email) { 
        this.email = email; 
    }
}
