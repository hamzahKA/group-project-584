/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.unihustle.model;

/**
 *
 * @author Hamzah KA
 */
import java.io.Serializable;

/** Common profile data for ANY role (admin, employer, employee). */
public class UserProfile implements Serializable {
    private static final long serialVersionUID = 1L;

    private int userId;
    private String role;
    private String name;
    private String email;
    private boolean hasPhoto;

    public UserProfile() { }

    public int getUserId() { 
        return userId; 
    }
    public void setUserId(int userId) { 
        this.userId = userId; 
    }
    public String getRole() { 
        return role; 
    }
    public void setRole(String role) { 
        this.role = role; 
    }
    public String getName() {
        return name; 
    }
    public void setName(String name) { 
        this.name = name; 
    }
    public String getEmail() { 
        return email; 
    }
    public void setEmail(String email) { 
        this.email = email; 
    }
    public boolean isHasPhoto() { 
        return hasPhoto; 
    }
    public void setHasPhoto(boolean hasPhoto) { 
        this.hasPhoto = hasPhoto; 
    }
}
