package com.municipality.complaintservice.repository;

import com.municipality.complaintservice.model.Complaint;
import com.municipality.complaintservice.model.ComplaintStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ComplaintRepository extends JpaRepository<Complaint, Long> {
    
    List<Complaint> findByCitizenId(Long citizenId);
    
    List<Complaint> findByStatus(ComplaintStatus status);
    
    List<Complaint> findByDepartmentId(Long departmentId);
    
    List<Complaint> findByAssignedStaffId(Long staffId);
    
    List<Complaint> findByCategory(String category);
    
    @Query("SELECT c FROM Complaint c WHERE c.citizenId = :citizenId AND c.status IN :statuses")
    List<Complaint> findByCitizenIdAndStatusIn(@Param("citizenId") Long citizenId, @Param("statuses") List<ComplaintStatus> statuses);
    
    @Query("SELECT c FROM Complaint c WHERE c.departmentId = :departmentId AND c.status IN :statuses")
    List<Complaint> findByDepartmentIdAndStatusIn(@Param("departmentId") Long departmentId, @Param("statuses") List<ComplaintStatus> statuses);
    
    @Query("SELECT c FROM Complaint c WHERE c.createdAt >= :fromDate")
    List<Complaint> findComplaintsFromDate(@Param("fromDate") java.time.LocalDateTime fromDate);
    
    @Query("SELECT COUNT(c) FROM Complaint c WHERE c.status = :status")
    long countByStatus(@Param("status") ComplaintStatus status);
    
    @Query("SELECT COUNT(c) FROM Complaint c WHERE c.departmentId = :departmentId")
    long countByDepartment(@Param("departmentId") Long departmentId);
}