package com.municipal.complaintservice.web;

import com.municipal.complaintservice.integration.DepartmentClient;
import com.municipal.complaintservice.integration.UserClient;
import com.municipal.complaintservice.model.Complaint;
import com.municipal.complaintservice.model.ComplaintStatus;
import com.municipal.complaintservice.service.ComplaintService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Controller
@RequestMapping("/api/complaints")
public class ComplaintController {

    private final ComplaintService complaintService;
    private final UserClient userClient;
    private final DepartmentClient departmentClient;

    public ComplaintController(ComplaintService complaintService, UserClient userClient, DepartmentClient departmentClient) {
        this.complaintService = complaintService;
        this.userClient = userClient;
        this.departmentClient = departmentClient;
    }

    @GetMapping("/new")
    public String newComplaintForm() { return "complaint-form"; }

    @PostMapping
    @ResponseBody
    @PreAuthorize("hasRole('CITIZEN')")
    public ResponseEntity<?> create(@Valid Complaint complaint) {
        Complaint saved = complaintService.fileComplaint(complaint);
        Map<String, Object> user = userClient.getUserById(saved.getCitizenId());
        return ResponseEntity.ok(Map.of(
                "complaintId", saved.getId(),
                "status", saved.getStatus(),
                "citizen", user
        ));
    }

    @PutMapping("/{id}/assign/{departmentId}")
    @ResponseBody
    @PreAuthorize("hasAnyRole('ADMIN','STAFF')")
    public ResponseEntity<?> assign(@PathVariable Long id, @PathVariable Long departmentId) {
        return complaintService.assignDepartment(id, departmentId)
                .map(c -> ResponseEntity.ok(Map.of(
                        "complaintId", c.getId(),
                        "department", departmentClient.getDepartmentById(departmentId)
                )))
                .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/{id}/status/{status}")
    @ResponseBody
    @PreAuthorize("hasAnyRole('ADMIN','STAFF')")
    public ResponseEntity<?> updateStatus(@PathVariable Long id, @PathVariable ComplaintStatus status) {
        return complaintService.updateStatus(id, status)
                .map(c -> ResponseEntity.ok(Map.of("complaintId", c.getId(), "status", c.getStatus())))
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/{id}")
    @ResponseBody
    public ResponseEntity<?> get(@PathVariable Long id) {
        return complaintService.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
}