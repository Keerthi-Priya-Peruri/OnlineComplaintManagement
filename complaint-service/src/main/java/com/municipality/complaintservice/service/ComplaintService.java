package com.municipality.complaintservice.service;

import com.municipality.complaintservice.client.DepartmentServiceClient;
import com.municipality.complaintservice.client.UserServiceClient;
import com.municipality.complaintservice.dto.ComplaintDto;
import com.municipality.complaintservice.dto.ComplaintStatusChangeEvent;
import com.municipality.complaintservice.dto.ComplaintUpdateDto;
import com.municipality.complaintservice.dto.DepartmentDto;
import com.municipality.complaintservice.dto.UserDto;
import com.municipality.complaintservice.model.Complaint;
import com.municipality.complaintservice.model.ComplaintStatus;
import com.municipality.complaintservice.model.Priority;
import com.municipality.complaintservice.repository.ComplaintRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cloud.stream.function.StreamBridge;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class ComplaintService {
    
    @Autowired
    private ComplaintRepository complaintRepository;
    
    @Autowired
    private UserServiceClient userServiceClient;
    
    @Autowired
    private DepartmentServiceClient departmentServiceClient;
    
    @Autowired
    private StreamBridge streamBridge;
    
    public Complaint createComplaint(ComplaintDto complaintDto) {
        // Fetch citizen details from User Service
        UserDto citizen = userServiceClient.getUserById(complaintDto.getCitizenId());
        if (citizen == null) {
            throw new RuntimeException("Citizen not found with ID: " + complaintDto.getCitizenId());
        }
        
        // Create new complaint
        Complaint complaint = new Complaint();
        complaint.setTitle(complaintDto.getTitle());
        complaint.setDescription(complaintDto.getDescription());
        complaint.setCategory(complaintDto.getCategory());
        complaint.setCitizenId(complaintDto.getCitizenId());
        complaint.setCitizenName(citizen.getFullName());
        complaint.setCitizenEmail(citizen.getEmail());
        complaint.setCitizenPhone(citizen.getPhoneNumber());
        complaint.setLocation(complaintDto.getLocation());
        complaint.setStatus(ComplaintStatus.NEW);
        complaint.setPriority(complaintDto.getPriority());
        complaint.setCreatedAt(LocalDateTime.now());
        complaint.setUpdatedAt(LocalDateTime.now());
        
        Complaint savedComplaint = complaintRepository.save(complaint);
        
        // Publish event for new complaint
        publishStatusChangeEvent(savedComplaint, null, ComplaintStatus.NEW);
        
        return savedComplaint;
    }
    
    public Complaint updateComplaint(Long complaintId, ComplaintUpdateDto updateDto) {
        Optional<Complaint> optionalComplaint = complaintRepository.findById(complaintId);
        if (optionalComplaint.isEmpty()) {
            throw new RuntimeException("Complaint not found with ID: " + complaintId);
        }
        
        Complaint complaint = optionalComplaint.get();
        ComplaintStatus oldStatus = complaint.getStatus();
        
        // Update fields
        if (updateDto.getTitle() != null) {
            complaint.setTitle(updateDto.getTitle());
        }
        if (updateDto.getDescription() != null) {
            complaint.setDescription(updateDto.getDescription());
        }
        if (updateDto.getCategory() != null) {
            complaint.setCategory(updateDto.getCategory());
        }
        if (updateDto.getLocation() != null) {
            complaint.setLocation(updateDto.getLocation());
        }
        if (updateDto.getPriority() != null) {
            complaint.setPriority(updateDto.getPriority());
        }
        if (updateDto.getStatus() != null) {
            complaint.setStatus(updateDto.getStatus());
        }
        if (updateDto.getDepartmentId() != null) {
            complaint.setDepartmentId(updateDto.getDepartmentId());
            // Fetch department details
            DepartmentDto department = departmentServiceClient.getDepartmentById(updateDto.getDepartmentId());
            if (department != null) {
                complaint.setDepartmentName(department.getName());
            }
        }
        if (updateDto.getAssignedStaffId() != null) {
            complaint.setAssignedStaffId(updateDto.getAssignedStaffId());
            // Fetch staff details
            UserDto staff = userServiceClient.getUserById(updateDto.getAssignedStaffId());
            if (staff != null) {
                complaint.setAssignedStaffName(staff.getFullName());
            }
        }
        if (updateDto.getResolutionNotes() != null) {
            complaint.setResolutionNotes(updateDto.getResolutionNotes());
        }
        
        complaint.setUpdatedAt(LocalDateTime.now());
        
        // Set resolved date if status is RESOLVED
        if (updateDto.getStatus() == ComplaintStatus.RESOLVED) {
            complaint.setResolvedAt(LocalDateTime.now());
        }
        
        Complaint updatedComplaint = complaintRepository.save(complaint);
        
        // Publish event if status changed
        if (updateDto.getStatus() != null && !updateDto.getStatus().equals(oldStatus)) {
            publishStatusChangeEvent(updatedComplaint, oldStatus, updateDto.getStatus());
        }
        
        return updatedComplaint;
    }
    
    public Complaint getComplaintById(Long complaintId) {
        Optional<Complaint> optionalComplaint = complaintRepository.findById(complaintId);
        if (optionalComplaint.isEmpty()) {
            throw new RuntimeException("Complaint not found with ID: " + complaintId);
        }
        return optionalComplaint.get();
    }
    
    public List<Complaint> getAllComplaints() {
        return complaintRepository.findAll();
    }
    
    public List<Complaint> getComplaintsByCitizen(Long citizenId) {
        return complaintRepository.findByCitizenId(citizenId);
    }
    
    public List<Complaint> getComplaintsByStatus(ComplaintStatus status) {
        return complaintRepository.findByStatus(status);
    }
    
    public List<Complaint> getComplaintsByDepartment(Long departmentId) {
        return complaintRepository.findByDepartmentId(departmentId);
    }
    
    public List<Complaint> getComplaintsByCategory(String category) {
        return complaintRepository.findByCategory(category);
    }
    
    public void deleteComplaint(Long complaintId) {
        if (!complaintRepository.existsById(complaintId)) {
            throw new RuntimeException("Complaint not found with ID: " + complaintId);
        }
        complaintRepository.deleteById(complaintId);
    }
    
    public long getComplaintCountByStatus(ComplaintStatus status) {
        return complaintRepository.countByStatus(status);
    }
    
    public long getComplaintCountByDepartment(Long departmentId) {
        return complaintRepository.countByDepartment(departmentId);
    }
    
    private void publishStatusChangeEvent(Complaint complaint, ComplaintStatus oldStatus, ComplaintStatus newStatus) {
        ComplaintStatusChangeEvent event = new ComplaintStatusChangeEvent();
        event.setComplaintId(complaint.getId());
        event.setCitizenId(complaint.getCitizenId());
        event.setCitizenEmail(complaint.getCitizenEmail());
        event.setCitizenPhone(complaint.getCitizenPhone());
        event.setComplaintTitle(complaint.getTitle());
        event.setOldStatus(oldStatus != null ? oldStatus.name() : "NEW");
        event.setNewStatus(newStatus.name());
        event.setTimestamp(LocalDateTime.now());
        event.setUpdatedBy("SYSTEM"); // This could be enhanced to get actual user
        
        // Publish event to Kafka
        streamBridge.send("complaint-status-change", event);
    }
}