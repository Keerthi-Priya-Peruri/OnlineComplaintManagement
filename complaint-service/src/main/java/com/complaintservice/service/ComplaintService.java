package com.complaintservice.service;

import com.complaintservice.dto.ComplaintRequest;
import com.complaintservice.dto.ComplaintResponse;
import com.complaintservice.dto.DepartmentAssignRequest;
import com.complaintservice.dto.StatusUpdateRequest;
import com.complaintservice.model.Complaint;
import com.complaintservice.repository.ComplaintRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

/**
 * Service class for complaint business logic
 */
@Service
@Transactional
public class ComplaintService {

    private static final Logger logger = LoggerFactory.getLogger(ComplaintService.class);

    private final ComplaintRepository complaintRepository;

    @Autowired
    public ComplaintService(ComplaintRepository complaintRepository) {
        this.complaintRepository = complaintRepository;
    }

    /**
     * Create a new complaint
     * @param request complaint request data
     * @param citizenId ID of the citizen filing the complaint
     * @return created complaint response
     */
    public ComplaintResponse createComplaint(ComplaintRequest request, Long citizenId) {
        logger.info("Creating new complaint for citizen: {}", citizenId);

        Complaint complaint = new Complaint();
        complaint.setTitle(request.getTitle());
        complaint.setType(request.getType());
        complaint.setDescription(request.getDescription());
        complaint.setCitizenId(citizenId);
        complaint.setStatus("PENDING");

        Complaint savedComplaint = complaintRepository.save(complaint);
        logger.info("Complaint created successfully with ID: {}", savedComplaint.getId());

        return ComplaintResponse.from(savedComplaint);
    }

    /**
     * Get all complaints for a specific citizen
     * @param citizenId citizen ID
     * @return list of complaint responses
     */
    @Transactional(readOnly = true)
    public List<ComplaintResponse> getComplaintsByCitizen(Long citizenId) {
        logger.debug("Fetching complaints for citizen: {}", citizenId);
        
        List<Complaint> complaints = complaintRepository.findRecentComplaintsByCitizenId(citizenId);
        return complaints.stream()
                .map(ComplaintResponse::from)
                .collect(Collectors.toList());
    }

    /**
     * Get all complaints assigned to a specific department
     * @param departmentId department ID
     * @return list of complaint responses
     */
    @Transactional(readOnly = true)
    public List<ComplaintResponse> getComplaintsByDepartment(Long departmentId) {
        logger.debug("Fetching complaints for department: {}", departmentId);
        
        List<Complaint> complaints = complaintRepository.findByDepartmentId(departmentId);
        return complaints.stream()
                .map(ComplaintResponse::from)
                .collect(Collectors.toList());
    }

    /**
     * Get a specific complaint by ID
     * @param complaintId complaint ID
     * @return complaint response or null if not found
     */
    @Transactional(readOnly = true)
    public ComplaintResponse getComplaintById(Long complaintId) {
        logger.debug("Fetching complaint by ID: {}", complaintId);
        
        Optional<Complaint> complaint = complaintRepository.findById(complaintId);
        return complaint.map(ComplaintResponse::from).orElse(null);
    }

    /**
     * Update complaint status
     * @param complaintId complaint ID
     * @param request status update request
     * @param userRoles roles of the user making the update
     * @return updated complaint response
     * @throws IllegalArgumentException if complaint not found or status change not allowed
     */
    public ComplaintResponse updateComplaintStatus(Long complaintId, StatusUpdateRequest request, List<String> userRoles) {
        logger.info("Updating status for complaint: {} to status: {}", complaintId, request.getStatus());

        Optional<Complaint> optionalComplaint = complaintRepository.findById(complaintId);
        if (optionalComplaint.isEmpty()) {
            throw new IllegalArgumentException("Complaint not found with ID: " + complaintId);
        }

        Complaint complaint = optionalComplaint.get();

        // Validate status transition
        if (!isValidStatusTransition(complaint.getStatus(), request.getStatus(), userRoles)) {
            throw new IllegalArgumentException("Invalid status transition from " + complaint.getStatus() + " to " + request.getStatus());
        }

        complaint.setStatus(request.getStatus());
        complaint.setUpdatedAt(LocalDateTime.now());

        Complaint updatedComplaint = complaintRepository.save(complaint);
        logger.info("Complaint status updated successfully for ID: {}", complaintId);

        return ComplaintResponse.from(updatedComplaint);
    }

    /**
     * Assign department to a complaint
     * @param complaintId complaint ID
     * @param request department assignment request
     * @param userRoles roles of the user making the assignment
     * @return updated complaint response
     * @throws IllegalArgumentException if complaint not found or user not authorized
     */
    public ComplaintResponse assignDepartment(Long complaintId, DepartmentAssignRequest request, List<String> userRoles) {
        logger.info("Assigning department: {} to complaint: {}", request.getDepartmentId(), complaintId);

        // Only ADMIN can assign departments
        if (!userRoles.contains("ADMIN")) {
            throw new IllegalArgumentException("Only administrators can assign departments to complaints");
        }

        Optional<Complaint> optionalComplaint = complaintRepository.findById(complaintId);
        if (optionalComplaint.isEmpty()) {
            throw new IllegalArgumentException("Complaint not found with ID: " + complaintId);
        }

        Complaint complaint = optionalComplaint.get();
        complaint.setDepartmentId(request.getDepartmentId());
        complaint.setUpdatedAt(LocalDateTime.now());

        // If complaint is still pending and we're assigning it, mark as IN_PROGRESS
        if ("PENDING".equals(complaint.getStatus())) {
            complaint.setStatus("IN_PROGRESS");
        }

        Complaint updatedComplaint = complaintRepository.save(complaint);
        logger.info("Department assigned successfully to complaint: {}", complaintId);

        return ComplaintResponse.from(updatedComplaint);
    }

    /**
     * Get unassigned complaints (for admin dashboard)
     * @return list of unassigned complaint responses
     */
    @Transactional(readOnly = true)
    public List<ComplaintResponse> getUnassignedComplaints() {
        logger.debug("Fetching unassigned complaints");
        
        List<Complaint> complaints = complaintRepository.findUnassignedComplaints();
        return complaints.stream()
                .map(ComplaintResponse::from)
                .collect(Collectors.toList());
    }

    /**
     * Get complaint statistics
     * @return statistics map
     */
    @Transactional(readOnly = true)
    public ComplaintStatistics getComplaintStatistics() {
        logger.debug("Fetching complaint statistics");

        long totalComplaints = complaintRepository.countTotalComplaints();
        long pendingComplaints = complaintRepository.countByStatus("PENDING");
        long inProgressComplaints = complaintRepository.countByStatus("IN_PROGRESS");
        long resolvedComplaints = complaintRepository.countByStatus("RESOLVED");
        long rejectedComplaints = complaintRepository.countByStatus("REJECTED");

        return new ComplaintStatistics(totalComplaints, pendingComplaints, inProgressComplaints, resolvedComplaints, rejectedComplaints);
    }

    /**
     * Validate if status transition is allowed
     * @param currentStatus current status
     * @param newStatus new status
     * @param userRoles user roles
     * @return true if transition is valid
     */
    private boolean isValidStatusTransition(String currentStatus, String newStatus, List<String> userRoles) {
        // ADMIN can change any status
        if (userRoles.contains("ADMIN")) {
            return true;
        }

        // STAFF can only change from certain statuses
        if (userRoles.contains("STAFF")) {
            switch (currentStatus) {
                case "PENDING":
                    return "IN_PROGRESS".equals(newStatus);
                case "IN_PROGRESS":
                    return "RESOLVED".equals(newStatus) || "REJECTED".equals(newStatus);
                default:
                    return false;
            }
        }

        // CITIZEN cannot change status
        return false;
    }

    /**
     * Inner class for complaint statistics
     */
    public static class ComplaintStatistics {
        private final long totalComplaints;
        private final long pendingComplaints;
        private final long inProgressComplaints;
        private final long resolvedComplaints;
        private final long rejectedComplaints;

        public ComplaintStatistics(long totalComplaints, long pendingComplaints, long inProgressComplaints, 
                                 long resolvedComplaints, long rejectedComplaints) {
            this.totalComplaints = totalComplaints;
            this.pendingComplaints = pendingComplaints;
            this.inProgressComplaints = inProgressComplaints;
            this.resolvedComplaints = resolvedComplaints;
            this.rejectedComplaints = rejectedComplaints;
        }

        // Getters
        public long getTotalComplaints() { return totalComplaints; }
        public long getPendingComplaints() { return pendingComplaints; }
        public long getInProgressComplaints() { return inProgressComplaints; }
        public long getResolvedComplaints() { return resolvedComplaints; }
        public long getRejectedComplaints() { return rejectedComplaints; }
    }
}