package com.complaintservice.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;

/**
 * DTO for complaint status update requests
 */
public class StatusUpdateRequest {

    @NotBlank(message = "Status is required")
    @Pattern(regexp = "PENDING|IN_PROGRESS|RESOLVED|REJECTED", 
             message = "Status must be one of: PENDING, IN_PROGRESS, RESOLVED, REJECTED")
    private String status;

    private String notes; // Optional field for additional notes

    // Default constructor
    public StatusUpdateRequest() {
    }

    // Constructor with required fields
    public StatusUpdateRequest(String status) {
        this.status = status;
    }

    // Constructor with all fields
    public StatusUpdateRequest(String status, String notes) {
        this.status = status;
        this.notes = notes;
    }

    // Getters and Setters
    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }

    @Override
    public String toString() {
        return "StatusUpdateRequest{" +
                "status='" + status + '\'' +
                ", notes='" + notes + '\'' +
                '}';
    }
}