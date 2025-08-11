package com.complaintservice.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

/**
 * DTO for complaint creation requests
 */
public class ComplaintRequest {

    @NotBlank(message = "Title is required")
    @Size(min = 5, max = 100, message = "Title must be between 5 and 100 characters")
    private String title;

    @NotBlank(message = "Type is required")
    @Pattern(regexp = "WATER|SANITATION|ROADS|ELECTRICITY|OTHER", 
             message = "Type must be one of: WATER, SANITATION, ROADS, ELECTRICITY, OTHER")
    private String type;

    @NotBlank(message = "Description is required")
    @Size(min = 10, max = 2000, message = "Description must be between 10 and 2000 characters")
    private String description;

    // Default constructor
    public ComplaintRequest() {
    }

    // Constructor with all fields
    public ComplaintRequest(String title, String type, String description) {
        this.title = title;
        this.type = type;
        this.description = description;
    }

    // Getters and Setters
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

    @Override
    public String toString() {
        return "ComplaintRequest{" +
                "title='" + title + '\'' +
                ", type='" + type + '\'' +
                ", description='" + description + '\'' +
                '}';
    }
}