package com.municipal.complaintservice.messaging;

import java.time.Instant;

public class ComplaintStatusChangedEvent {
    private Long complaintId;
    private String status;
    private Long citizenId;
    private Instant occurredAt;

    public ComplaintStatusChangedEvent() {}

    public ComplaintStatusChangedEvent(Long complaintId, String status, Long citizenId, Instant occurredAt) {
        this.complaintId = complaintId;
        this.status = status;
        this.citizenId = citizenId;
        this.occurredAt = occurredAt;
    }

    public Long getComplaintId() { return complaintId; }
    public void setComplaintId(Long complaintId) { this.complaintId = complaintId; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Long getCitizenId() { return citizenId; }
    public void setCitizenId(Long citizenId) { this.citizenId = citizenId; }
    public Instant getOccurredAt() { return occurredAt; }
    public void setOccurredAt(Instant occurredAt) { this.occurredAt = occurredAt; }
}