package com.municipality.departmentservice.controller;

import com.municipality.departmentservice.dto.CreateStaffDto;
import com.municipality.departmentservice.dto.DepartmentDto;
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
@RequestMapping("/api/staff")
public class StaffApiController {
    
    @Autowired
    private DepartmentService departmentService;
    
    // Staff endpoints (accessible by STAFF and ADMIN)
    @GetMapping
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<DepartmentDto.StaffDto>> getAllStaff() {
        List<Staff> staffMembers = departmentService.getAllStaff();
        List<DepartmentDto.StaffDto> staffDtos = staffMembers.stream()
                .map(this::convertStaffToDto)
                .collect(Collectors.toList());
        return ResponseEntity.ok(staffDtos);
    }
    
    @GetMapping("/{id}")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<DepartmentDto.StaffDto> getStaffById(@PathVariable Long id) {
        try {
            Staff staff = departmentService.getStaffById(id);
            DepartmentDto.StaffDto dto = convertStaffToDto(staff);
            return ResponseEntity.ok(dto);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @GetMapping("/username/{username}")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<DepartmentDto.StaffDto> getStaffByUsername(@PathVariable String username) {
        try {
            Staff staff = departmentService.getStaffByUsername(username);
            DepartmentDto.StaffDto dto = convertStaffToDto(staff);
            return ResponseEntity.ok(dto);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @GetMapping("/search")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<DepartmentDto.StaffDto>> searchStaff(@RequestParam String query) {
        List<Staff> staffMembers = departmentService.searchStaff(query);
        List<DepartmentDto.StaffDto> staffDtos = staffMembers.stream()
                .map(this::convertStaffToDto)
                .collect(Collectors.toList());
        return ResponseEntity.ok(staffDtos);
    }
    
    @GetMapping("/department/{departmentId}")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<DepartmentDto.StaffDto>> getStaffByDepartment(@PathVariable Long departmentId) {
        try {
            List<Staff> staffMembers = departmentService.getStaffByDepartment(departmentId);
            List<DepartmentDto.StaffDto> staffDtos = staffMembers.stream()
                    .map(this::convertStaffToDto)
                    .collect(Collectors.toList());
            return ResponseEntity.ok(staffDtos);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @GetMapping("/category/{category}")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<DepartmentDto.StaffDto>> getStaffByCategory(@PathVariable String category) {
        try {
            List<Staff> staffMembers = departmentService.findActiveStaffByCategory(category);
            List<DepartmentDto.StaffDto> staffDtos = staffMembers.stream()
                    .map(this::convertStaffToDto)
                    .collect(Collectors.toList());
            return ResponseEntity.ok(staffDtos);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    // Admin endpoints
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<DepartmentDto.StaffDto> createStaff(@Valid @RequestBody CreateStaffDto createDto) {
        try {
            Staff staff = departmentService.createStaff(createDto);
            DepartmentDto.StaffDto dto = convertStaffToDto(staff);
            return ResponseEntity.status(HttpStatus.CREATED).body(dto);
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }
    
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<DepartmentDto.StaffDto> updateStaff(@PathVariable Long id, 
                                                            @Valid @RequestBody CreateStaffDto updateDto) {
        try {
            Staff staff = departmentService.updateStaff(id, updateDto);
            DepartmentDto.StaffDto dto = convertStaffToDto(staff);
            return ResponseEntity.ok(dto);
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }
    
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> deleteStaff(@PathVariable Long id) {
        try {
            departmentService.deleteStaff(id);
            return ResponseEntity.noContent().build();
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }
    
    // Statistics endpoints
    @GetMapping("/stats/department/{departmentId}/count")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<Long> getActiveStaffCountByDepartment(@PathVariable Long departmentId) {
        try {
            long count = departmentService.getActiveStaffCountByDepartment(departmentId);
            return ResponseEntity.ok(count);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @GetMapping("/stats/by-category")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<List<Object[]>> getStaffCountByDepartmentCategory() {
        List<Object[]> stats = departmentService.getStaffCountByDepartmentCategory();
        return ResponseEntity.ok(stats);
    }
    
    // Helper method to convert Staff to StaffDto
    private DepartmentDto.StaffDto convertStaffToDto(Staff staff) {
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
    }
}