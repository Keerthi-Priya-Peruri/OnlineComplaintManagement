package com.municipality.complaintservice.dto;

import java.util.List;

public class DepartmentDto {
    
    private Long id;
    private String name;
    private String description;
    private String category;
    private String contactNumber;
    private String email;
    private List<StaffDto> staffMembers;
    
    // Constructors
    public DepartmentDto() {}
    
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
    
    public List<StaffDto> getStaffMembers() {
        return staffMembers;
    }
    
    public void setStaffMembers(List<StaffDto> staffMembers) {
        this.staffMembers = staffMembers;
    }
    
    // Inner class for staff members
    public static class StaffDto {
        private Long id;
        private String username;
        private String fullName;
        private String email;
        private String phoneNumber;
        
        public StaffDto() {}
        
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
    }
}