package com.unihustle.model;

import java.io.Serializable;

/**
 * Model (JavaBean) for table STATUS.
 */
public class Status implements Serializable {
    private static final long serialVersionUID = 1L;

    private int statusId;
    private String description;

    public Status() { }

    public int getStatusId() { 
        return statusId; 
    }
    public void setStatusId(int statusId) { 
        this.statusId = statusId; 
    }
    public String getDescription() { 
        return description; 
    }
    public void setDescription(String description) { 
        this.description = description; 
    }
}
