package com.municipality.departmentservice.repository;

import com.municipality.departmentservice.model.Staff;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface StaffRepository extends JpaRepository<Staff, Long> {
    
    // Find by username
    Optional<Staff> findByUsername(String username);
    
    // Find by email
    Optional<Staff> findByEmail(String email);
    
    // Find by active status
    List<Staff> findByIsActiveTrue();
    
    // Find by department
    List<Staff> findByDepartmentId(Long departmentId);
    
    // Find active staff by department
    List<Staff> findByDepartmentIdAndIsActiveTrue(Long departmentId);
    
    // Find by department category
    @Query("SELECT s FROM Staff s JOIN s.department d WHERE d.category = :category AND s.isActive = true")
    List<Staff> findActiveByDepartmentCategory(@Param("category") String category);
    
    // Search staff by name, username, or email
    @Query("SELECT s FROM Staff s WHERE s.isActive = true AND " +
           "(LOWER(s.fullName) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(s.username) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(s.email) LIKE LOWER(CONCAT('%', :query, '%')))")
    List<Staff> searchActiveStaff(@Param("query") String query);
    
    // Count active staff by department
    @Query("SELECT COUNT(s) FROM Staff s WHERE s.department.id = :departmentId AND s.isActive = true")
    long countActiveByDepartment(@Param("departmentId") Long departmentId);
    
    // Count staff by department category
    @Query("SELECT d.category, COUNT(s) FROM Staff s JOIN s.department d " +
           "WHERE s.isActive = true GROUP BY d.category")
    List<Object[]> countByDepartmentCategory();
    
    // Check if username exists (excluding current staff for updates)
    @Query("SELECT COUNT(s) > 0 FROM Staff s WHERE LOWER(s.username) = LOWER(:username) AND s.id != :excludeId")
    boolean existsByUsernameIgnoreCaseExcludingId(@Param("username") String username, @Param("excludeId") Long excludeId);
    
    // Check if email exists (excluding current staff for updates)
    @Query("SELECT COUNT(s) > 0 FROM Staff s WHERE LOWER(s.email) = LOWER(:email) AND s.id != :excludeId")
    boolean existsByEmailIgnoreCaseExcludingId(@Param("email") String email, @Param("excludeId") Long excludeId);
    
    // Find staff with department information
    @Query("SELECT s, d FROM Staff s JOIN s.department d WHERE s.isActive = true")
    List<Object[]> findActiveStaffWithDepartments();
}