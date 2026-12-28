package com.unihustle.model;

import java.io.Serializable;

/**
 * Model (JavaBean) for table EMPLOYER.
 */
public class Employer implements Serializable {
    private static final long serialVersionUID = 1L;

    private int employerId;
    private String employerName;
    private String password;
    private String email;

    public Employer() { }

    public int getEmployerId() { 
        return employerId; 
    }
    public void setEmployerId(int employerId) { 
        this.employerId = employerId; 
    }
    public String getEmployerName() { 
        return employerName; 
    }
    public void setEmployerName(String employerName) { 
        this.employerName = employerName; 
    }
    public String getPassword() { 
        return password; 
    }
    public void setPassword(String password) { 
        this.password = password; 
    }
    public String getEmail() { 
        return email; 
    }
    public void setEmail(String email) { 
        this.email = email; 
    }
}
