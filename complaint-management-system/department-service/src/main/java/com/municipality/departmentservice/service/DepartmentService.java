package com.municipality.departmentservice.service;

import com.municipality.departmentservice.dto.CreateDepartmentDto;
import com.municipality.departmentservice.dto.CreateStaffDto;
import com.municipality.departmentservice.dto.DepartmentDto;
import com.municipality.departmentservice.model.Department;
import com.municipality.departmentservice.model.Staff;
import com.municipality.departmentservice.repository.DepartmentRepository;
import com.municipality.departmentservice.repository.StaffRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class DepartmentService {
    
    @Autowired
    private DepartmentRepository departmentRepository;
    
    @Autowired
    private StaffRepository staffRepository;
    
    // Department methods
    public List<Department> getAllDepartments() {
        return departmentRepository.findByIsActiveTrue();
    }
    
    public Department getDepartmentById(Long id) {
        return departmentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Department not found with id: " + id));
    }
    
    public Department getDepartmentByCategory(String category) {
        List<Department> departments = departmentRepository.findByCategoryAndIsActiveTrue(category);
        if (departments.isEmpty()) {
            throw new RuntimeException("No active department found for category: " + category);
        }
        return departments.get(0); // Return first department for the category
    }
    
    public List<Department> getDepartmentsByCategory(String category) {
        return departmentRepository.findByCategoryAndIsActiveTrue(category);
    }
    
    public List<Department> searchDepartments(String query) {
        if (query == null || query.trim().isEmpty()) {
            return getAllDepartments();
        }
        return departmentRepository.searchActiveDepartments(query.trim());
    }
    
    public Department createDepartment(CreateDepartmentDto createDto) {
        // Validate unique name
        if (departmentRepository.findByNameIgnoreCase(createDto.getName()).isPresent()) {
            throw new RuntimeException("Department with name '" + createDto.getName() + "' already exists");
        }
        
        Department department = new Department();
        department.setName(createDto.getName());
        department.setDescription(createDto.getDescription());
        department.setCategory(createDto.getCategory());
        department.setContactNumber(createDto.getContactNumber());
        department.setEmail(createDto.getEmail());
        department.setActive(true);
        
        return departmentRepository.save(department);
    }
    
    public Department updateDepartment(Long id, CreateDepartmentDto updateDto) {
        Department department = getDepartmentById(id);
        
        // Check if name is being changed and if it conflicts with existing names
        if (!department.getName().equalsIgnoreCase(updateDto.getName()) &&
            departmentRepository.existsByNameIgnoreCaseExcludingId(updateDto.getName(), id)) {
            throw new RuntimeException("Department with name '" + updateDto.getName() + "' already exists");
        }
        
        department.setName(updateDto.getName());
        department.setDescription(updateDto.getDescription());
        department.setCategory(updateDto.getCategory());
        department.setContactNumber(updateDto.getContactNumber());
        department.setEmail(updateDto.getEmail());
        
        return departmentRepository.save(department);
    }
    
    public void deleteDepartment(Long id) {
        Department department = getDepartmentById(id);
        
        // Check if department has active staff
        long activeStaffCount = staffRepository.countActiveByDepartment(id);
        if (activeStaffCount > 0) {
            throw new RuntimeException("Cannot delete department with active staff members. Please reassign or deactivate staff first.");
        }
        
        department.setActive(false);
        departmentRepository.save(department);
    }
    
    // Staff methods
    public List<Staff> getAllStaff() {
        return staffRepository.findByIsActiveTrue();
    }
    
    public Staff getStaffById(Long id) {
        return staffRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Staff not found with id: " + id));
    }
    
    public Staff getStaffByUsername(String username) {
        return staffRepository.findByUsername(username)
                .orElseThrow(() -> new RuntimeException("Staff not found with username: " + username));
    }
    
    public List<Staff> getStaffByDepartment(Long departmentId) {
        return staffRepository.findByDepartmentIdAndIsActiveTrue(departmentId);
    }
    
    public List<Staff> findActiveStaffByCategory(String category) {
        return staffRepository.findActiveByDepartmentCategory(category);
    }
    
    public List<Staff> searchStaff(String query) {
        if (query == null || query.trim().isEmpty()) {
            return getAllStaff();
        }
        return staffRepository.searchActiveStaff(query.trim());
    }
    
    public Staff createStaff(CreateStaffDto createDto) {
        // Validate unique username
        if (staffRepository.findByUsername(createDto.getUsername()).isPresent()) {
            throw new RuntimeException("Staff with username '" + createDto.getUsername() + "' already exists");
        }
        
        // Validate unique email
        if (createDto.getEmail() != null && 
            staffRepository.findByEmail(createDto.getEmail()).isPresent()) {
            throw new RuntimeException("Staff with email '" + createDto.getEmail() + "' already exists");
        }
        
        // Validate department exists
        Department department = getDepartmentById(createDto.getDepartmentId());
        
        Staff staff = new Staff();
        staff.setUsername(createDto.getUsername());
        staff.setFullName(createDto.getFullName());
        staff.setEmail(createDto.getEmail());
        staff.setPhoneNumber(createDto.getPhoneNumber());
        staff.setAddress(createDto.getAddress());
        staff.setActive(true);
        staff.setDepartment(department);
        
        return staffRepository.save(staff);
    }
    
    public Staff updateStaff(Long id, CreateStaffDto updateDto) {
        Staff staff = getStaffById(id);
        
        // Check if username is being changed and if it conflicts with existing usernames
        if (!staff.getUsername().equalsIgnoreCase(updateDto.getUsername()) &&
            staffRepository.existsByUsernameIgnoreCaseExcludingId(updateDto.getUsername(), id)) {
            throw new RuntimeException("Staff with username '" + updateDto.getUsername() + "' already exists");
        }
        
        // Check if email is being changed and if it conflicts with existing emails
        if (updateDto.getEmail() != null && !updateDto.getEmail().equals(staff.getEmail()) &&
            staffRepository.existsByEmailIgnoreCaseExcludingId(updateDto.getEmail(), id)) {
            throw new RuntimeException("Staff with email '" + updateDto.getEmail() + "' already exists");
        }
        
        // Validate department exists if being changed
        if (!staff.getDepartment().getId().equals(updateDto.getDepartmentId())) {
            Department department = getDepartmentById(updateDto.getDepartmentId());
            staff.setDepartment(department);
        }
        
        staff.setUsername(updateDto.getUsername());
        staff.setFullName(updateDto.getFullName());
        staff.setEmail(updateDto.getEmail());
        staff.setPhoneNumber(updateDto.getPhoneNumber());
        staff.setAddress(updateDto.getAddress());
        
        return staffRepository.save(staff);
    }
    
    public void deleteStaff(Long id) {
        Staff staff = getStaffById(id);
        staff.setActive(false);
        staffRepository.save(staff);
    }
    
    // Statistics methods
    public long getActiveDepartmentCount() {
        return departmentRepository.countByIsActiveTrue();
    }
    
    public List<Object[]> getDepartmentCountByCategory() {
        return departmentRepository.countByCategory();
    }
    
    public long getActiveStaffCountByDepartment(Long departmentId) {
        return staffRepository.countActiveByDepartment(departmentId);
    }
    
    public List<Object[]> getStaffCountByDepartmentCategory() {
        return staffRepository.countByDepartmentCategory();
    }
    
    // DTO conversion methods
    public DepartmentDto convertToDto(Department department) {
        DepartmentDto dto = new DepartmentDto();
        dto.setId(department.getId());
        dto.setName(department.getName());
        dto.setDescription(department.getDescription());
        dto.setCategory(department.getCategory());
        dto.setContactNumber(department.getContactNumber());
        dto.setEmail(department.getEmail());
        dto.setActive(department.isActive());
        dto.setCreatedAt(department.getCreatedAt());
        dto.setUpdatedAt(department.getUpdatedAt());
        
        // Convert staff members to DTOs
        List<DepartmentDto.StaffDto> staffDtos = department.getStaffMembers().stream()
                .filter(Staff::isActive)
                .map(staff -> {
                    DepartmentDto.StaffDto staffDto = new DepartmentDto.StaffDto();
                    staffDto.setId(staff.getId());
                    staffDto.setUsername(staff.getUsername());
                    staffDto.setFullName(staff.getFullName());
                    staffDto.setEmail(staff.getEmail());
                    staffDto.setPhoneNumber(staff.getPhoneNumber());
                    staffDto.setAddress(staff.getAddress());
                    staffDto.setActive(staff.isActive());
                    staffDto.setCreatedAt(staff.getCreatedAt());
                    return staffDto;
                })
                .toList();
        
        dto.setStaffMembers(staffDtos);
        return dto;
    }
}