package com.complaintservice.dto;

import com.complaintservice.model.Complaint;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * DTO for complaint responses
 */
public class ComplaintResponse {

    private Long id;
    private String title;
    private String type;
    private String description;
    private String status;
    private Long citizenId;
    private Long departmentId;
    private String createdAt;
    private String updatedAt;

    // Default constructor
    public ComplaintResponse() {
    }

    // Constructor from Complaint entity
    public ComplaintResponse(Complaint complaint) {
        this.id = complaint.getId();
        this.title = complaint.getTitle();
        this.type = complaint.getType();
        this.description = complaint.getDescription();
        this.status = complaint.getStatus();
        this.citizenId = complaint.getCitizenId();
        this.departmentId = complaint.getDepartmentId();
        
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        this.createdAt = complaint.getCreatedAt() != null ? complaint.getCreatedAt().format(formatter) : null;
        this.updatedAt = complaint.getUpdatedAt() != null ? complaint.getUpdatedAt().format(formatter) : null;
    }

    // Static factory method
    public static ComplaintResponse from(Complaint complaint) {
        return new ComplaintResponse(complaint);
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Long getCitizenId() {
        return citizenId;
    }

    public void setCitizenId(Long citizenId) {
        this.citizenId = citizenId;
    }

    public Long getDepartmentId() {
        return departmentId;
    }

    public void setDepartmentId(Long departmentId) {
        this.departmentId = departmentId;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }

    public String getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(String updatedAt) {
        this.updatedAt = updatedAt;
    }

    @Override
    public String toString() {
        return "ComplaintResponse{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", type='" + type + '\'' +
                ", status='" + status + '\'' +
                ", citizenId=" + citizenId +
                ", departmentId=" + departmentId +
                ", createdAt='" + createdAt + '\'' +
                ", updatedAt='" + updatedAt + '\'' +
                '}';
    }
}