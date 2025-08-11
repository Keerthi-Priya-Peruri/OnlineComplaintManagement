package com.municipal.complaintservice.service;

import com.municipal.complaintservice.messaging.ComplaintStatusChangedEvent;
import com.municipal.complaintservice.model.Complaint;
import com.municipal.complaintservice.model.ComplaintStatus;
import com.municipal.complaintservice.repository.ComplaintRepository;
import org.springframework.cloud.stream.function.StreamBridge;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.Optional;

@Service
public class ComplaintService {
    private final ComplaintRepository complaintRepository;
    private final StreamBridge streamBridge;

    public ComplaintService(ComplaintRepository complaintRepository, StreamBridge streamBridge) {
        this.complaintRepository = complaintRepository;
        this.streamBridge = streamBridge;
    }

    @Transactional
    public Complaint fileComplaint(Complaint complaint) {
        complaint.setStatus(ComplaintStatus.NEW);
        Complaint saved = complaintRepository.save(complaint);
        return saved;
    }

    @Transactional
    public Optional<Complaint> assignDepartment(Long id, Long departmentId) {
        return complaintRepository.findById(id).map(c -> {
            c.setDepartmentId(departmentId);
            return complaintRepository.save(c);
        });
    }

    @Transactional
    public Optional<Complaint> updateStatus(Long id, ComplaintStatus status) {
        return complaintRepository.findById(id).map(c -> {
            c.setStatus(status);
            Complaint saved = complaintRepository.save(c);
            ComplaintStatusChangedEvent evt = new ComplaintStatusChangedEvent(
                    saved.getId(), saved.getStatus().name(), saved.getCitizenId(), Instant.now());
            streamBridge.send("complaintStatusChanged-out-0", evt);
            return saved;
        });
    }

    public Optional<Complaint> findById(Long id) { return complaintRepository.findById(id); }
}