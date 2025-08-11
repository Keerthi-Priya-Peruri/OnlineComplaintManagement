package com.municipality.complaintservice.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public class ComplaintDto {
    
    @NotBlank(message = "Title is required")
    private String title;
    
    @NotBlank(message = "Description is required")
    private String description;
    
    @NotBlank(message = "Category is required")
    private String category;
    
    @NotNull(message = "Citizen ID is required")
    private Long citizenId;
    
    private String location;
    
    private String priority;
    
    // Constructors
    public ComplaintDto() {}
    
    public ComplaintDto(String title, String description, String category, Long citizenId, String location) {
        this.title = title;
        this.description = description;
        this.category = category;
        this.citizenId = citizenId;
        this.location = location;
    }
    
    // Getters and Setters
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getCategory() {
        return category;
    }
    
    public void setCategory(String category) {
        this.category = category;
    }
    
    public Long getCitizenId() {
        return citizenId;
    }
    
    public void setCitizenId(Long citizenId) {
        this.citizenId = citizenId;
    }
    
    public String getLocation() {
        return location;
    }
    
    public void setLocation(String location) {
        this.location = location;
    }
    
    public String getPriority() {
        return priority;
    }
    
    public void setPriority(String priority) {
        this.priority = priority;
    }
}