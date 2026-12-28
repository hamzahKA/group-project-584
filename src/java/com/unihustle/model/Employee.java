package com.unihustle.model;

import java.io.Serializable;

/**
 * Model (JavaBean) for table EMPLOYEE.
 */
public class Employee implements Serializable {
    private static final long serialVersionUID = 1L;

    private int employeeId;
    private String employeeName;
    private String password;
    private String email;

    public Employee() { }

    public int getEmployeeId() { 
        return employeeId; 
    }
    public void setEmployeeId(int employeeId) { 
        this.employeeId = employeeId; 
    }
    public String getEmployeeName() { 
        return employeeName; 
    }
    public void setEmployeeName(String employeeName) { 
        this.employeeName = employeeName; 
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

