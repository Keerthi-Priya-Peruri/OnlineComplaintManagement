package com.municipal.departmentservice.model;

import jakarta.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "departments")
public class Department {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String name;

    private String description;

    @ElementCollection
    @CollectionTable(name = "department_staff", joinColumns = @JoinColumn(name = "department_id"))
    @Column(name = "staff_user_id")
    private List<Long> staffUserIds = new ArrayList<>();

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public List<Long> getStaffUserIds() { return staffUserIds; }
    public void setStaffUserIds(List<Long> staffUserIds) { this.staffUserIds = staffUserIds; }
}