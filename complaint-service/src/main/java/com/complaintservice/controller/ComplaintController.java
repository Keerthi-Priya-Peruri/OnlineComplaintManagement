package com.complaintservice.controller;

import com.complaintservice.dto.ComplaintRequest;
import com.complaintservice.dto.ComplaintResponse;
import com.complaintservice.dto.DepartmentAssignRequest;
import com.complaintservice.dto.StatusUpdateRequest;
import com.complaintservice.service.ComplaintService;
import com.complaintservice.util.JwtUtil;
import io.jsonwebtoken.Claims;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * Controller for complaint management and user session handling
 */
@Controller
public class ComplaintController {

    private static final Logger logger = LoggerFactory.getLogger(ComplaintController.class);

    private final JwtUtil jwtUtil;
    private final ComplaintService complaintService;

    @Autowired
    public ComplaintController(JwtUtil jwtUtil, ComplaintService complaintService) {
        this.jwtUtil = jwtUtil;
        this.complaintService = complaintService;
    }

    /**
     * Show token entry page
     */
    @GetMapping("/")
    public String showTokenEntryPage() {
        return "token-entry";
    }

    /**
     * Process JWT token and create session
     */
    @PostMapping("/session/token")
    public String processToken(@RequestParam("token") String token, 
                             HttpSession session,
                             RedirectAttributes redirectAttributes) {
        try {
            // Remove "Bearer " prefix if present
            if (token.startsWith("Bearer ")) {
                token = token.substring(7);
            }

            // Validate token and extract claims
            Claims claims = jwtUtil.validateTokenAndGetClaims(token);
            
            Long userId = jwtUtil.extractUserId(claims);
            String email = jwtUtil.extractEmail(claims);
            String name = jwtUtil.extractName(claims);
            List<String> roles = jwtUtil.extractRoles(claims);

            // Store user information in session
            session.setAttribute("userId", userId);
            session.setAttribute("userEmail", email);
            session.setAttribute("userName", name);
            session.setAttribute("userRoles", roles);

            logger.info("Session created for user: {} with roles: {}", email, roles);

            // Redirect to dashboard
            return "redirect:/dashboard";

        } catch (JwtUtil.JwtValidationException e) {
            logger.warn("JWT validation failed: {}", e.getMessage());
            redirectAttributes.addFlashAttribute("error", "Invalid token: " + e.getMessage());
            return "redirect:/";
        } catch (Exception e) {
            logger.error("Error processing token: {}", e.getMessage());
            redirectAttributes.addFlashAttribute("error", "Token processing failed. Please try again.");
            return "redirect:/";
        }
    }

    /**
     * Show role-based dashboard
     */
    @GetMapping("/dashboard")
    public String showDashboard(HttpSession session, Model model) {
        @SuppressWarnings("unchecked")
        List<String> roles = (List<String>) session.getAttribute("userRoles");
        Long userId = (Long) session.getAttribute("userId");
        String userName = (String) session.getAttribute("userName");
        String userEmail = (String) session.getAttribute("userEmail");

        model.addAttribute("userName", userName);
        model.addAttribute("userEmail", userEmail);
        model.addAttribute("userRoles", roles);

        // Route to role-specific dashboard
        if (roles.contains("ADMIN")) {
            // Get statistics for admin
            ComplaintService.ComplaintStatistics stats = complaintService.getComplaintStatistics();
            List<ComplaintResponse> unassignedComplaints = complaintService.getUnassignedComplaints();
            
            model.addAttribute("statistics", stats);
            model.addAttribute("unassignedComplaints", unassignedComplaints);
            
            return "dashboard-admin";
        } else if (roles.contains("STAFF")) {
            // For now, assume staff works on all departments - in real app, this would be department-specific
            List<ComplaintResponse> assignedComplaints = complaintService.getComplaintsByDepartment(1L); // Example dept ID
            model.addAttribute("assignedComplaints", assignedComplaints);
            
            return "dashboard-staff";
        } else {
            // CITIZEN dashboard
            List<ComplaintResponse> myComplaints = complaintService.getComplaintsByCitizen(userId);
            model.addAttribute("myComplaints", myComplaints);
            
            return "dashboard-citizen";
        }
    }

    /**
     * Show complaint form (CITIZEN only)
     */
    @GetMapping("/complaints/new")
    public String showComplaintForm(Model model, HttpSession session) {
        @SuppressWarnings("unchecked")
        List<String> roles = (List<String>) session.getAttribute("userRoles");
        
        if (!roles.contains("CITIZEN")) {
            return "redirect:/dashboard";
        }

        model.addAttribute("complaintRequest", new ComplaintRequest());
        return "complaint-form";
    }

    /**
     * Create new complaint
     */
    @PostMapping("/complaints")
    public String createComplaint(@Valid @ModelAttribute("complaintRequest") ComplaintRequest request,
                                BindingResult bindingResult,
                                HttpSession session,
                                Model model,
                                RedirectAttributes redirectAttributes) {
        @SuppressWarnings("unchecked")
        List<String> roles = (List<String>) session.getAttribute("userRoles");
        Long userId = (Long) session.getAttribute("userId");
        
        if (!roles.contains("CITIZEN")) {
            return "redirect:/dashboard";
        }

        if (bindingResult.hasErrors()) {
            model.addAttribute("complaintRequest", request);
            return "complaint-form";
        }

        try {
            ComplaintResponse response = complaintService.createComplaint(request, userId);
            redirectAttributes.addFlashAttribute("success", "Complaint submitted successfully! ID: " + response.getId());
            return "redirect:/complaints/mine";
        } catch (Exception e) {
            logger.error("Error creating complaint: {}", e.getMessage());
            model.addAttribute("error", "Failed to create complaint: " + e.getMessage());
            model.addAttribute("complaintRequest", request);
            return "complaint-form";
        }
    }

    /**
     * Show citizen's complaints
     */
    @GetMapping("/complaints/mine")
    public String showMyComplaints(HttpSession session, Model model) {
        @SuppressWarnings("unchecked")
        List<String> roles = (List<String>) session.getAttribute("userRoles");
        Long userId = (Long) session.getAttribute("userId");
        
        if (!roles.contains("CITIZEN")) {
            return "redirect:/dashboard";
        }

        List<ComplaintResponse> complaints = complaintService.getComplaintsByCitizen(userId);
        model.addAttribute("complaints", complaints);
        
        return "complaint-list";
    }

    /**
     * Show staff assigned complaints
     */
    @GetMapping("/complaints/assigned")
    public String showAssignedComplaints(HttpSession session, Model model) {
        @SuppressWarnings("unchecked")
        List<String> roles = (List<String>) session.getAttribute("userRoles");
        
        if (!roles.contains("STAFF")) {
            return "redirect:/dashboard";
        }

        // In a real application, you would get the staff's department ID from the user service
        // For this demo, we'll use department ID 1
        List<ComplaintResponse> complaints = complaintService.getComplaintsByDepartment(1L);
        model.addAttribute("complaints", complaints);
        
        return "complaint-list-staff";
    }

    /**
     * Show complaint details
     */
    @GetMapping("/complaints/{id}")
    public String showComplaintDetails(@PathVariable Long id, Model model, HttpSession session) {
        ComplaintResponse complaint = complaintService.getComplaintById(id);
        if (complaint == null) {
            return "redirect:/dashboard";
        }

        @SuppressWarnings("unchecked")
        List<String> roles = (List<String>) session.getAttribute("userRoles");
        Long userId = (Long) session.getAttribute("userId");

        // Check access permissions
        boolean canView = false;
        if (roles.contains("ADMIN")) {
            canView = true;
        } else if (roles.contains("STAFF") && complaint.getDepartmentId() != null) {
            // In real app, check if staff belongs to the department
            canView = true;
        } else if (roles.contains("CITIZEN") && complaint.getCitizenId().equals(userId)) {
            canView = true;
        }

        if (!canView) {
            return "redirect:/dashboard";
        }

        model.addAttribute("complaint", complaint);
        model.addAttribute("userRoles", roles);
        model.addAttribute("statusUpdateRequest", new StatusUpdateRequest());
        model.addAttribute("departmentAssignRequest", new DepartmentAssignRequest());
        
        return "complaint-detail";
    }

    /**
     * Update complaint status
     */
    @PostMapping("/complaints/{id}/status")
    public String updateComplaintStatus(@PathVariable Long id,
                                      @Valid @ModelAttribute StatusUpdateRequest request,
                                      BindingResult bindingResult,
                                      HttpSession session,
                                      RedirectAttributes redirectAttributes) {
        @SuppressWarnings("unchecked")
        List<String> roles = (List<String>) session.getAttribute("userRoles");

        if (!roles.contains("STAFF") && !roles.contains("ADMIN")) {
            return "redirect:/dashboard";
        }

        if (bindingResult.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Invalid status update request");
            return "redirect:/complaints/" + id;
        }

        try {
            complaintService.updateComplaintStatus(id, request, roles);
            redirectAttributes.addFlashAttribute("success", "Complaint status updated successfully");
        } catch (Exception e) {
            logger.error("Error updating complaint status: {}", e.getMessage());
            redirectAttributes.addFlashAttribute("error", "Failed to update status: " + e.getMessage());
        }

        return "redirect:/complaints/" + id;
    }

    /**
     * Assign department to complaint
     */
    @PostMapping("/complaints/{id}/assign")
    public String assignDepartment(@PathVariable Long id,
                                 @Valid @ModelAttribute DepartmentAssignRequest request,
                                 BindingResult bindingResult,
                                 HttpSession session,
                                 RedirectAttributes redirectAttributes) {
        @SuppressWarnings("unchecked")
        List<String> roles = (List<String>) session.getAttribute("userRoles");

        if (!roles.contains("ADMIN")) {
            return "redirect:/dashboard";
        }

        if (bindingResult.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Invalid department assignment request");
            return "redirect:/complaints/" + id;
        }

        try {
            complaintService.assignDepartment(id, request, roles);
            redirectAttributes.addFlashAttribute("success", "Department assigned successfully");
        } catch (Exception e) {
            logger.error("Error assigning department: {}", e.getMessage());
            redirectAttributes.addFlashAttribute("error", "Failed to assign department: " + e.getMessage());
        }

        return "redirect:/complaints/" + id;
    }

    /**
     * Logout user
     */
    @PostMapping("/logout")
    public String logout(HttpSession session, RedirectAttributes redirectAttributes) {
        session.invalidate();
        redirectAttributes.addFlashAttribute("success", "Logged out successfully");
        return "redirect:/";
    }
}