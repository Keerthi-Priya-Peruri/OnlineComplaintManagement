package com.municipal.departmentservice.web;

import com.municipal.departmentservice.model.Department;
import com.municipal.departmentservice.repository.DepartmentRepository;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/departments")
public class DepartmentController {

    private final DepartmentRepository departmentRepository;

    public DepartmentController(DepartmentRepository departmentRepository) {
        this.departmentRepository = departmentRepository;
    }

    @GetMapping
    public List<Department> list() { return departmentRepository.findAll(); }

    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public Department create(@Valid @RequestBody Department department) {
        return departmentRepository.save(department);
    }

    @PostMapping("/{id}/staff")
    @PreAuthorize("hasAnyRole('ADMIN','STAFF')")
    public ResponseEntity<?> assignStaff(@PathVariable Long id, @RequestBody List<Long> staffUserIds) {
        return departmentRepository.findById(id)
                .map(dep -> {
                    dep.setStaffUserIds(staffUserIds);
                    departmentRepository.save(dep);
                    return ResponseEntity.ok(Map.of("status", "updated"));
                })
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> get(@PathVariable Long id) {
        return departmentRepository.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/{id}/staff")
    public ResponseEntity<?> staff(@PathVariable Long id) {
        return departmentRepository.findById(id)
                .map(dep -> ResponseEntity.ok(Map.of("departmentId", id, "staffUserIds", dep.getStaffUserIds())))
                .orElse(ResponseEntity.notFound().build());
    }
}