package com.unihustle.model;

import java.io.Serializable;

/**
 * Model (JavaBean) for table JOBAPPROVE.
 */
public class JobApprove implements Serializable {
    private static final long serialVersionUID = 1L;

    private int jobApproveId;
    private String description;

    public JobApprove() { }

    public int getJobApproveId() { 
        return jobApproveId; 
    }
    public void setJobApproveId(int jobApproveId) { 
        this.jobApproveId = jobApproveId; 
    }
    public String getDescription() { 
        return description; 
    }
    public void setDescription(String description) { 
        this.description = description; 
    }
}
