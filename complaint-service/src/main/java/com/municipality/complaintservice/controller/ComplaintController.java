package com.municipality.complaintservice.controller;

import com.municipality.complaintservice.dto.ComplaintDto;
import com.municipality.complaintservice.dto.ComplaintUpdateDto;
import com.municipality.complaintservice.model.Complaint;
import com.municipality.complaintservice.model.ComplaintStatus;
import com.municipality.complaintservice.service.ComplaintService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/")
public class ComplaintController {
    
    @Autowired
    private ComplaintService complaintService;
    
    // JSP Pages
    @GetMapping("/")
    public String home(Model model) {
        List<Complaint> recentComplaints = complaintService.getAllComplaints();
        model.addAttribute("recentComplaints", recentComplaints);
        return "home";
    }
    
    @GetMapping("/complaints/new")
    @PreAuthorize("hasRole('CITIZEN')")
    public String newComplaintForm(Model model) {
        model.addAttribute("complaintDto", new ComplaintDto());
        return "new-complaint";
    }
    
    @PostMapping("/complaints/new")
    @PreAuthorize("hasRole('CITIZEN')")
    public String createComplaint(@Valid @ModelAttribute ComplaintDto complaintDto, 
                                 BindingResult result, 
                                 HttpServletRequest request,
                                 RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "new-complaint";
        }
        
        try {
            Long userId = (Long) request.getAttribute("userId");
            complaintDto.setCitizenId(userId);
            complaintService.createComplaint(complaintDto);
            redirectAttributes.addFlashAttribute("success", "Complaint submitted successfully!");
            return "redirect:/complaints/my";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error submitting complaint: " + e.getMessage());
            return "redirect:/complaints/new";
        }
    }
    
    @GetMapping("/complaints/my")
    @PreAuthorize("hasRole('CITIZEN')")
    public String myComplaints(Model model, HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        List<Complaint> complaints = complaintService.getComplaintsByCitizen(userId);
        model.addAttribute("complaints", complaints);
        return "my-complaints";
    }
    
    @GetMapping("/complaints/{id}")
    public String viewComplaint(@PathVariable Long id, Model model) {
        try {
            Complaint complaint = complaintService.getComplaintById(id);
            model.addAttribute("complaint", complaint);
            return "view-complaint";
        } catch (Exception e) {
            model.addAttribute("error", "Complaint not found");
            return "error";
        }
    }
    
    @GetMapping("/complaints/{id}/edit")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public String editComplaintForm(@PathVariable Long id, Model model) {
        try {
            Complaint complaint = complaintService.getComplaintById(id);
            ComplaintUpdateDto updateDto = new ComplaintUpdateDto();
            updateDto.setTitle(complaint.getTitle());
            updateDto.setDescription(complaint.getDescription());
            updateDto.setCategory(complaint.getCategory());
            updateDto.setLocation(complaint.getLocation());
            updateDto.setPriority(complaint.getPriority());
            updateDto.setStatus(complaint.getStatus());
            updateDto.setDepartmentId(complaint.getDepartmentId());
            updateDto.setAssignedStaffId(complaint.getAssignedStaffId());
            updateDto.setResolutionNotes(complaint.getResolutionNotes());
            
            model.addAttribute("complaint", complaint);
            model.addAttribute("updateDto", updateDto);
            return "edit-complaint";
        } catch (Exception e) {
            model.addAttribute("error", "Complaint not found");
            return "error";
        }
    }
    
    @PostMapping("/complaints/{id}/edit")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public String updateComplaint(@PathVariable Long id, 
                                 @Valid @ModelAttribute ComplaintUpdateDto updateDto,
                                 BindingResult result,
                                 RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "edit-complaint";
        }
        
        try {
            complaintService.updateComplaint(id, updateDto);
            redirectAttributes.addFlashAttribute("success", "Complaint updated successfully!");
            return "redirect:/complaints/" + id;
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error updating complaint: " + e.getMessage());
            return "redirect:/complaints/" + id + "/edit";
        }
    }
    
    @GetMapping("/complaints/status/{status}")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public String complaintsByStatus(@PathVariable String status, Model model) {
        try {
            ComplaintStatus complaintStatus = ComplaintStatus.valueOf(status.toUpperCase());
            List<Complaint> complaints = complaintService.getComplaintsByStatus(complaintStatus);
            model.addAttribute("complaints", complaints);
            model.addAttribute("status", status);
            return "complaints-by-status";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", "Invalid status");
            return "error";
        }
    }
    
    // REST API Endpoints
    @PostMapping("/api/complaints")
    @ResponseBody
    @PreAuthorize("hasRole('CITIZEN')")
    public Complaint createComplaintApi(@Valid @RequestBody ComplaintDto complaintDto, 
                                       HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        complaintDto.setCitizenId(userId);
        return complaintService.createComplaint(complaintDto);
    }
    
    @GetMapping("/api/complaints")
    @ResponseBody
    public List<Complaint> getAllComplaintsApi() {
        return complaintService.getAllComplaints();
    }
    
    @GetMapping("/api/complaints/{id}")
    @ResponseBody
    public Complaint getComplaintByIdApi(@PathVariable Long id) {
        return complaintService.getComplaintById(id);
    }
    
    @PutMapping("/api/complaints/{id}")
    @ResponseBody
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public Complaint updateComplaintApi(@PathVariable Long id, 
                                       @Valid @RequestBody ComplaintUpdateDto updateDto) {
        return complaintService.updateComplaint(id, updateDto);
    }
    
    @DeleteMapping("/api/complaints/{id}")
    @ResponseBody
    @PreAuthorize("hasRole('ADMIN')")
    public String deleteComplaintApi(@PathVariable Long id) {
        complaintService.deleteComplaint(id);
        return "Complaint deleted successfully";
    }
    
    @GetMapping("/api/complaints/citizen/{citizenId}")
    @ResponseBody
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN') or #citizenId == authentication.principal.id")
    public List<Complaint> getComplaintsByCitizenApi(@PathVariable Long citizenId) {
        return complaintService.getComplaintsByCitizen(citizenId);
    }
    
    @GetMapping("/api/complaints/status/{status}")
    @ResponseBody
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public List<Complaint> getComplaintsByStatusApi(@PathVariable String status) {
        ComplaintStatus complaintStatus = ComplaintStatus.valueOf(status.toUpperCase());
        return complaintService.getComplaintsByStatus(complaintStatus);
    }
    
    @GetMapping("/api/complaints/department/{departmentId}")
    @ResponseBody
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public List<Complaint> getComplaintsByDepartmentApi(@PathVariable Long departmentId) {
        return complaintService.getComplaintsByDepartment(departmentId);
    }
}