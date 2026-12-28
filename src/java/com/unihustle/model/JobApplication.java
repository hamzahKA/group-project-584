package com.unihustle.model;

import java.io.Serializable;

/**
 * Model (JavaBean) for table JOBAPPLICATION.
 * Fields from 'employeeName' down are display-only (filled by JOIN queries, not stored in the table).
 */
public class JobApplication implements Serializable {
    private static final long serialVersionUID = 1L;

    private int applicationId;
    private int employeeId;
    private int jobId;
    private int statusId;
    private String employeeName;
    private String employeeEmail;
    private String jobTitle;
    private String location;
    private String salary;
    private String employerName;
    private String statusDesc;

    public JobApplication() { }

    public int getApplicationId() { 
        return applicationId; 
    }
    public void setApplicationId(int applicationId) { 
        this.applicationId = applicationId; 
    }
    public int getEmployeeId() { 
        return employeeId; 
    }
    public void setEmployeeId(int employeeId) { 
        this.employeeId = employeeId; 
    }
    public int getJobId() { 
        return jobId; 
    }
    public void setJobId(int jobId) { 
        this.jobId = jobId; 
    }
    public int getStatusId() { 
        return statusId; 
    }
    public void setStatusId(int statusId) { 
        this.statusId = statusId; 
    }
    public String getEmployeeName() { 
        return employeeName; 
    }
    public void setEmployeeName(String employeeName) { 
        this.employeeName = employeeName; 
    }
    public String getEmployeeEmail() { 
        return employeeEmail; 
    }
    public void setEmployeeEmail(String employeeEmail) { 
        this.employeeEmail = employeeEmail; 
    }
    public String getJobTitle() { 
        return jobTitle; 
    }
    public void setJobTitle(String jobTitle) { 
        this.jobTitle = jobTitle; 
    }
    public String getLocation() { 
        return location; 
    }
    public void setLocation(String location) { 
        this.location = location; 
    }
    public String getSalary() { 
        return salary; 
    }
    public void setSalary(String salary) { 
        this.salary = salary; 
    }
    public String getEmployerName() { 
        return employerName; 
    }
    public void setEmployerName(String employerName) { 
        this.employerName = employerName; 
    }
    public String getStatusDesc() { 
        return statusDesc; 
    }
    public void setStatusDesc(String statusDesc) { 
        this.statusDesc = statusDesc; 
    }
}
