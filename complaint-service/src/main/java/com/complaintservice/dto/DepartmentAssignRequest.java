package com.complaintservice.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

/**
 * DTO for department assignment requests
 */
public class DepartmentAssignRequest {

    @NotNull(message = "Department ID is required")
    @Positive(message = "Department ID must be a positive number")
    private Long departmentId;

    private String notes; // Optional field for assignment notes

    // Default constructor
    public DepartmentAssignRequest() {
    }

    // Constructor with required fields
    public DepartmentAssignRequest(Long departmentId) {
        this.departmentId = departmentId;
    }

    // Constructor with all fields
    public DepartmentAssignRequest(Long departmentId, String notes) {
        this.departmentId = departmentId;
        this.notes = notes;
    }

    // Getters and Setters
    public Long getDepartmentId() {
        return departmentId;
    }

    public void setDepartmentId(Long departmentId) {
        this.departmentId = departmentId;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }

    @Override
    public String toString() {
        return "DepartmentAssignRequest{" +
                "departmentId=" + departmentId +
                ", notes='" + notes + '\'' +
                '}';
    }
}