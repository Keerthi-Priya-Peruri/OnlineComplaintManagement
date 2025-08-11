package com.municipality.departmentservice.controller;

import com.municipality.departmentservice.dto.CreateDepartmentDto;
import com.municipality.departmentservice.dto.CreateStaffDto;
import com.municipality.departmentservice.dto.DepartmentDto;
import com.municipality.departmentservice.model.Department;
import com.municipality.departmentservice.model.Staff;
import com.municipality.departmentservice.service.DepartmentService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/departments")
public class DepartmentApiController {
    
    @Autowired
    private DepartmentService departmentService;
    
    // Public endpoints
    @GetMapping("/public/categories")
    public ResponseEntity<List<String>> getDepartmentCategories() {
        List<String> categories = List.of("WATER", "SANITATION", "ROADS", "ELECTRICITY", "WASTE", "OTHER");
        return ResponseEntity.ok(categories);
    }
    
    @GetMapping("/public/{id}")
    public ResponseEntity<DepartmentDto> getDepartmentById(@PathVariable Long id) {
        try {
            Department department = departmentService.getDepartmentById(id);
            DepartmentDto dto = departmentService.convertToDto(department);
            return ResponseEntity.ok(dto);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @GetMapping("/public/category/{category}")
    public ResponseEntity<DepartmentDto> getDepartmentByCategory(@PathVariable String category) {
        try {
            Department department = departmentService.getDepartmentByCategory(category);
            DepartmentDto dto = departmentService.convertToDto(department);
            return ResponseEntity.ok(dto);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    // Authenticated endpoints
    @GetMapping
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<DepartmentDto>> getAllDepartments() {
        List<Department> departments = departmentService.getAllDepartments();
        List<DepartmentDto> dtos = departments.stream()
                .map(departmentService::convertToDto)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }
    
    @GetMapping("/search")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<DepartmentDto>> searchDepartments(@RequestParam String query) {
        List<Department> departments = departmentService.searchDepartments(query);
        List<DepartmentDto> dtos = departments.stream()
                .map(departmentService::convertToDto)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }
    
    @GetMapping("/category/{category}")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<DepartmentDto>> getDepartmentsByCategory(@PathVariable String category) {
        List<Department> departments = departmentService.getDepartmentsByCategory(category);
        List<DepartmentDto> dtos = departments.stream()
                .map(departmentService::convertToDto)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }
    
    // Admin endpoints
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<DepartmentDto> createDepartment(@Valid @RequestBody CreateDepartmentDto createDto) {
        try {
            Department department = departmentService.createDepartment(createDto);
            DepartmentDto dto = departmentService.convertToDto(department);
            return ResponseEntity.status(HttpStatus.CREATED).body(dto);
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }
    
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<DepartmentDto> updateDepartment(@PathVariable Long id, 
                                                       @Valid @RequestBody CreateDepartmentDto updateDto) {
        try {
            Department department = departmentService.updateDepartment(id, updateDto);
            DepartmentDto dto = departmentService.convertToDto(department);
            return ResponseEntity.ok(dto);
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }
    
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> deleteDepartment(@PathVariable Long id) {
        try {
            departmentService.deleteDepartment(id);
            return ResponseEntity.noContent().build();
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }
    
    // Staff management endpoints
    @GetMapping("/{id}/staff")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<DepartmentDto.StaffDto>> getDepartmentStaff(@PathVariable Long id) {
        try {
            List<Staff> staffMembers = departmentService.getStaffByDepartment(id);
            List<DepartmentDto.StaffDto> staffDtos = staffMembers.stream()
                    .map(staff -> {
                        DepartmentDto.StaffDto dto = new DepartmentDto.StaffDto();
                        dto.setId(staff.getId());
                        dto.setUsername(staff.getUsername());
                        dto.setFullName(staff.getFullName());
                        dto.setEmail(staff.getEmail());
                        dto.setPhoneNumber(staff.getPhoneNumber());
                        dto.setAddress(staff.getAddress());
                        dto.setActive(staff.isActive());
                        dto.setCreatedAt(staff.getCreatedAt());
                        return dto;
                    })
                    .collect(Collectors.toList());
            return ResponseEntity.ok(staffDtos);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @PostMapping("/{id}/staff")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<DepartmentDto.StaffDto> addStaffToDepartment(@PathVariable Long id, 
                                                                    @Valid @RequestBody CreateStaffDto createDto) {
        try {
            // Ensure the staff is assigned to the correct department
            createDto.setDepartmentId(id);
            Staff staff = departmentService.createStaff(createDto);
            
            DepartmentDto.StaffDto staffDto = new DepartmentDto.StaffDto();
            staffDto.setId(staff.getId());
            staffDto.setUsername(staff.getUsername());
            staffDto.setFullName(staff.getFullName());
            staffDto.setEmail(staff.getEmail());
            staffDto.setPhoneNumber(staff.getPhoneNumber());
            staffDto.setAddress(staff.getAddress());
            staffDto.setActive(staff.isActive());
            staffDto.setCreatedAt(staff.getCreatedAt());
            
            return ResponseEntity.status(HttpStatus.CREATED).body(staffDto);
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }
    
    // Statistics endpoints
    @GetMapping("/stats/count")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<Long> getActiveDepartmentCount() {
        long count = departmentService.getActiveDepartmentCount();
        return ResponseEntity.ok(count);
    }
    
    @GetMapping("/stats/by-category")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<Object[]>> getDepartmentCountByCategory() {
        List<Object[]> stats = departmentService.getDepartmentCountByCategory();
        return ResponseEntity.ok(stats);
    }
}