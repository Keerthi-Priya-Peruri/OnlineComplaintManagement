package com.complaintservice.repository;

import com.complaintservice.model.Complaint;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository interface for Complaint entities
 */
@Repository
public interface ComplaintRepository extends JpaRepository<Complaint, Long> {

    /**
     * Find all complaints by citizen ID
     * @param citizenId the citizen ID
     * @return list of complaints for the citizen
     */
    List<Complaint> findByCitizenId(Long citizenId);

    /**
     * Find all complaints by department ID
     * @param departmentId the department ID
     * @return list of complaints assigned to the department
     */
    List<Complaint> findByDepartmentId(Long departmentId);

    /**
     * Find complaints by status
     * @param status the complaint status
     * @return list of complaints with the specified status
     */
    List<Complaint> findByStatus(String status);

    /**
     * Find complaints by citizen ID and status
     * @param citizenId the citizen ID
     * @param status the complaint status
     * @return list of complaints for the citizen with the specified status
     */
    List<Complaint> findByCitizenIdAndStatus(Long citizenId, String status);

    /**
     * Find complaints by department ID and status
     * @param departmentId the department ID
     * @param status the complaint status
     * @return list of complaints for the department with the specified status
     */
    List<Complaint> findByDepartmentIdAndStatus(Long departmentId, String status);

    /**
     * Count total complaints
     * @return total number of complaints
     */
    @Query("SELECT COUNT(c) FROM Complaint c")
    long countTotalComplaints();

    /**
     * Count complaints by status
     * @param status the complaint status
     * @return number of complaints with the specified status
     */
    long countByStatus(String status);

    /**
     * Find recent complaints ordered by creation date (most recent first)
     * @param citizenId the citizen ID
     * @return list of recent complaints for the citizen
     */
    @Query("SELECT c FROM Complaint c WHERE c.citizenId = :citizenId ORDER BY c.createdAt DESC")
    List<Complaint> findRecentComplaintsByCitizenId(@Param("citizenId") Long citizenId);

    /**
     * Find unassigned complaints (where department ID is null)
     * @return list of unassigned complaints
     */
    @Query("SELECT c FROM Complaint c WHERE c.departmentId IS NULL ORDER BY c.createdAt ASC")
    List<Complaint> findUnassignedComplaints();
}