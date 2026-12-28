package com.unihustle.model;

import java.io.Serializable;

/**
 * Model (JavaBean) for table JOBTYPE.
 */
public class JobType implements Serializable {
    private static final long serialVersionUID = 1L;

    private int jobTypeId;
    private String description;

    public JobType() { }

    public int getJobTypeId() { 
        return jobTypeId; 
    }
    public void setJobTypeId(int jobTypeId) { 
        this.jobTypeId = jobTypeId; 
    }
    public String getDescription() { 
        return description; 
    }
    public void setDescription(String description) { 
        this.description = description; 
    }
}
