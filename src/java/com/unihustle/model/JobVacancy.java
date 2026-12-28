package com.unihustle.model;

import java.io.Serializable;
import java.util.Date;

/**
 * Model (JavaBean) for table JOBVACANCY.
 * Fields from 'employerName' down are display-only (filled by JOIN queries, not stored in the table).
 */
public class JobVacancy implements Serializable {
    private static final long serialVersionUID = 1L;

    private int jobId;
    private Integer adminId;
    private int employerId;
    private int jobTypeId;
    private int jobApproveId;
    private String location;
    private String jobTitle;
    private String salary;
    private String jobDescription;
    private Date postDate;
    private String employerName;
    private String jobTypeDesc;
    private String approveDesc;
    private int applicantCount;

    public JobVacancy() { }

    public int getJobId() { 
        return jobId; 
    }
    public void setJobId(int jobId) { 
        this.jobId = jobId; 
    }
    public Integer getAdminId() { 
        return adminId; 
    }
    public void setAdminId(Integer adminId) { 
        this.adminId = adminId; 
    }
    public int getEmployerId() { 
        return employerId; 
    }
    public void setEmployerId(int employerId) { 
        this.employerId = employerId; 
    }
    public int getJobTypeId() { 
        return jobTypeId; 
    }
    public void setJobTypeId(int jobTypeId) {
        this.jobTypeId = jobTypeId; 
    }
    public int getJobApproveId() { 
        return jobApproveId; 
    }
    public void setJobApproveId(int jobApproveId) { 
        this.jobApproveId = jobApproveId; 
    }
    public String getLocation() { 
        return location; 
    }
    public void setLocation(String location) { 
        this.location = location; 
    }
    public String getJobTitle() { 
        return jobTitle; 
    }
    public void setJobTitle(String jobTitle) { 
        this.jobTitle = jobTitle; 
    }
    public String getSalary() { 
        return salary; 
    }
    public void setSalary(String salary) { 
        this.salary = salary; 
    }
    public String getJobDescription() { 
        return jobDescription; 
    }
    public void setJobDescription(String jobDescription) { 
        this.jobDescription = jobDescription; 
    }
    public Date getPostDate() { 
        return postDate; 
    }
    public void setPostDate(Date postDate) { 
        this.postDate = postDate; 
    }
    public String getEmployerName() { 
        return employerName; 
    }
    public void setEmployerName(String employerName) { 
        this.employerName = employerName; 
    }
    public String getJobTypeDesc() { 
        return jobTypeDesc; 
    }
    public void setJobTypeDesc(String jobTypeDesc) { 
        this.jobTypeDesc = jobTypeDesc; 
    }
    public String getApproveDesc() { 
        return approveDesc; 
    }
    public void setApproveDesc(String approveDesc) { 
        this.approveDesc = approveDesc; 
    }
    public int getApplicantCount() { 
        return applicantCount; 
    }
    public void setApplicantCount(int applicantCount) { 
        this.applicantCount = applicantCount; 
    }
}
