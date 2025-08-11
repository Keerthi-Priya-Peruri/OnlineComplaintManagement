package com.municipality.departmentservice.dto;

import java.time.LocalDateTime;
import java.util.List;
import java.util.ArrayList;

public class DepartmentDto {
    private Long id;
    private String name;
    private String description;
    private String category;
    private String contactNumber;
    private String email;
    private boolean isActive;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private List<StaffDto> staffMembers = new ArrayList<>();
    
    // Constructors
    public DepartmentDto() {}
    
    public DepartmentDto(Long id, String name, String description, String category, 
                        String contactNumber, String email, boolean isActive) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.category = category;
        this.contactNumber = contactNumber;
        this.email = email;
        this.isActive = isActive;
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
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
    
    public String getContactNumber() {
        return contactNumber;
    }
    
    public void setContactNumber(String contactNumber) {
        this.contactNumber = contactNumber;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public boolean isActive() {
        return isActive;
    }
    
    public void setActive(boolean active) {
        isActive = active;
    }
    
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
    
    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    public List<StaffDto> getStaffMembers() {
        return staffMembers;
    }
    
    public void setStaffMembers(List<StaffDto> staffMembers) {
        this.staffMembers = staffMembers;
    }
    
    // Inner class for Staff DTO
    public static class StaffDto {
        private Long id;
        private String username;
        private String fullName;
        private String email;
        private String phoneNumber;
        private String address;
        private boolean isActive;
        private LocalDateTime createdAt;
        
        // Constructors
        public StaffDto() {}
        
        public StaffDto(Long id, String username, String fullName, String email, 
                       String phoneNumber, String address, boolean isActive) {
            this.id = id;
            this.username = username;
            this.fullName = fullName;
            this.email = email;
            this.phoneNumber = phoneNumber;
            this.address = address;
            this.isActive = isActive;
        }
        
        // Getters and Setters
        public Long getId() {
            return id;
        }
        
        public void setId(Long id) {
            this.id = id;
        }
        
        public String getUsername() {
            return username;
        }
        
        public void setUsername(String username) {
            this.username = username;
        }
        
        public String getFullName() {
            return fullName;
        }
        
        public void setFullName(String fullName) {
            this.fullName = fullName;
        }
        
        public String getEmail() {
            return email;
        }
        
        public void setEmail(String email) {
            this.email = email;
        }
        
        public String getPhoneNumber() {
            return phoneNumber;
        }
        
        public void setPhoneNumber(String phoneNumber) {
            this.phoneNumber = phoneNumber;
        }
        
        public String getAddress() {
            return address;
        }
        
        public void setAddress(String address) {
            this.address = address;
        }
        
        public boolean isActive() {
            return isActive;
        }
        
        public void setActive(boolean active) {
            isActive = active;
        }
        
        public LocalDateTime getCreatedAt() {
            return createdAt;
        }
        
        public void setCreatedAt(LocalDateTime createdAt) {
            this.createdAt = createdAt;
        }
    }
}