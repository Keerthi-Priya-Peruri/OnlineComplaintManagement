package com.municipality.complaintservice.dto;

import com.municipality.complaintservice.model.ComplaintStatus;
import java.time.LocalDateTime;

public class ComplaintStatusChangeEvent {
    
    private Long complaintId;
    private Long citizenId;
    private String citizenEmail;
    private String citizenPhone;
    private String complaintTitle;
    private ComplaintStatus oldStatus;
    private ComplaintStatus newStatus;
    private LocalDateTime timestamp;
    private String updatedBy;
    
    // Constructors
    public ComplaintStatusChangeEvent() {}
    
    public ComplaintStatusChangeEvent(Long complaintId, Long citizenId, String citizenEmail, 
                                    String citizenPhone, String complaintTitle, 
                                    ComplaintStatus oldStatus, ComplaintStatus newStatus, 
                                    String updatedBy) {
        this.complaintId = complaintId;
        this.citizenId = citizenId;
        this.citizenEmail = citizenEmail;
        this.citizenPhone = citizenPhone;
        this.complaintTitle = complaintTitle;
        this.oldStatus = oldStatus;
        this.newStatus = newStatus;
        this.updatedBy = updatedBy;
        this.timestamp = LocalDateTime.now();
    }
    
    // Getters and Setters
    public Long getComplaintId() {
        return complaintId;
    }
    
    public void setComplaintId(Long complaintId) {
        this.complaintId = complaintId;
    }
    
    public Long getCitizenId() {
        return citizenId;
    }
    
    public void setCitizenId(Long citizenId) {
        this.citizenId = citizenId;
    }
    
    public String getCitizenEmail() {
        return citizenEmail;
    }
    
    public void setCitizenEmail(String citizenEmail) {
        this.citizenEmail = citizenEmail;
    }
    
    public String getCitizenPhone() {
        return citizenPhone;
    }
    
    public void setCitizenPhone(String citizenPhone) {
        this.citizenPhone = citizenPhone;
    }
    
    public String getComplaintTitle() {
        return complaintTitle;
    }
    
    public void setComplaintTitle(String complaintTitle) {
        this.complaintTitle = complaintTitle;
    }
    
    public ComplaintStatus getOldStatus() {
        return oldStatus;
    }
    
    public void setOldStatus(ComplaintStatus oldStatus) {
        this.oldStatus = oldStatus;
    }
    
    public ComplaintStatus getNewStatus() {
        return newStatus;
    }
    
    public void setNewStatus(ComplaintStatus newStatus) {
        this.newStatus = newStatus;
    }
    
    public LocalDateTime getTimestamp() {
        return timestamp;
    }
    
    public void setTimestamp(LocalDateTime timestamp) {
        this.timestamp = timestamp;
    }
    
    public String getUpdatedBy() {
        return updatedBy;
    }
    
    public void setUpdatedBy(String updatedBy) {
        this.updatedBy = updatedBy;
    }
}