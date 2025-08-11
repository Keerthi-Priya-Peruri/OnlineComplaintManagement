package com.municipality.departmentservice.repository;

import com.municipality.departmentservice.model.Department;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface DepartmentRepository extends JpaRepository<Department, Long> {
    
    // Find by category
    List<Department> findByCategory(String category);
    
    // Find by active status
    List<Department> findByIsActiveTrue();
    
    // Find by category and active status
    List<Department> findByCategoryAndIsActiveTrue(String category);
    
    // Find by name (case-insensitive)
    Optional<Department> findByNameIgnoreCase(String name);
    
    // Search by name or description containing the query
    @Query("SELECT d FROM Department d WHERE d.isActive = true AND " +
           "(LOWER(d.name) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.description) LIKE LOWER(CONCAT('%', :query, '%')))")
    List<Department> searchActiveDepartments(@Param("query") String query);
    
    // Count by category
    @Query("SELECT d.category, COUNT(d) FROM Department d WHERE d.isActive = true GROUP BY d.category")
    List<Object[]> countByCategory();
    
    // Find departments with staff count
    @Query("SELECT d, COUNT(s) FROM Department d LEFT JOIN d.staffMembers s " +
           "WHERE d.isActive = true GROUP BY d")
    List<Object[]> findDepartmentsWithStaffCount();
    
    // Check if name exists (excluding current department for updates)
    @Query("SELECT COUNT(d) > 0 FROM Department d WHERE LOWER(d.name) = LOWER(:name) AND d.id != :excludeId")
    boolean existsByNameIgnoreCaseExcludingId(@Param("name") String name, @Param("excludeId") Long excludeId);
    
    // Find by multiple categories
    List<Department> findByCategoryInAndIsActiveTrue(List<String> categories);
}