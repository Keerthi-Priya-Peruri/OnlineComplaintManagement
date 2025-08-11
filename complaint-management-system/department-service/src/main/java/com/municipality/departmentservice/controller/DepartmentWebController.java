package com.municipality.departmentservice.controller;

import com.municipality.departmentservice.dto.CreateDepartmentDto;
import com.municipality.departmentservice.dto.CreateStaffDto;
import com.municipality.departmentservice.dto.DepartmentDto;
import com.municipality.departmentservice.model.Department;
import com.municipality.departmentservice.model.Staff;
import com.municipality.departmentservice.service.DepartmentService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.stream.Collectors;

@Controller
public class DepartmentWebController {
    
    @Autowired
    private DepartmentService departmentService;
    
    // Department pages
    @GetMapping("/departments")
    public String listDepartments(Model model) {
        List<Department> departments = departmentService.getAllDepartments();
        List<DepartmentDto> departmentDtos = departments.stream()
                .map(departmentService::convertToDto)
                .collect(Collectors.toList());
        
        model.addAttribute("departments", departmentDtos);
        model.addAttribute("totalDepartments", departments.size());
        return "departments/list";
    }
    
    @GetMapping("/departments/new")
    public String newDepartmentForm(Model model) {
        model.addAttribute("department", new CreateDepartmentDto());
        model.addAttribute("categories", List.of("WATER", "SANITATION", "ROADS", "ELECTRICITY", "WASTE", "OTHER"));
        return "departments/new";
    }
    
    @PostMapping("/departments")
    public String createDepartment(@Valid @ModelAttribute("department") CreateDepartmentDto department,
                                 BindingResult result, RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "departments/new";
        }
        
        try {
            Department created = departmentService.createDepartment(department);
            redirectAttributes.addFlashAttribute("success", "Department '" + created.getName() + "' created successfully!");
            return "redirect:/departments/" + created.getId();
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/departments/new";
        }
    }
    
    @GetMapping("/departments/{id}")
    public String viewDepartment(@PathVariable Long id, Model model) {
        try {
            Department department = departmentService.getDepartmentById(id);
            DepartmentDto departmentDto = departmentService.convertToDto(department);
            List<Staff> staffMembers = departmentService.getStaffByDepartment(id);
            
            model.addAttribute("department", departmentDto);
            model.addAttribute("staffMembers", staffMembers);
            model.addAttribute("staffCount", staffMembers.size());
            return "departments/view";
        } catch (RuntimeException e) {
            return "redirect:/departments";
        }
    }
    
    @GetMapping("/departments/{id}/edit")
    public String editDepartmentForm(@PathVariable Long id, Model model) {
        try {
            Department department = departmentService.getDepartmentById(id);
            CreateDepartmentDto editDto = new CreateDepartmentDto();
            editDto.setName(department.getName());
            editDto.setDescription(department.getDescription());
            editDto.setCategory(department.getCategory());
            editDto.setContactNumber(department.getContactNumber());
            editDto.setEmail(department.getEmail());
            
            model.addAttribute("department", editDto);
            model.addAttribute("departmentId", id);
            model.addAttribute("categories", List.of("WATER", "SANITATION", "ROADS", "ELECTRICITY", "WASTE", "OTHER"));
            return "departments/edit";
        } catch (RuntimeException e) {
            return "redirect:/departments";
        }
    }
    
    @PostMapping("/departments/{id}")
    public String updateDepartment(@PathVariable Long id, 
                                 @Valid @ModelAttribute("department") CreateDepartmentDto department,
                                 BindingResult result, RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "departments/edit";
        }
        
        try {
            Department updated = departmentService.updateDepartment(id, department);
            redirectAttributes.addFlashAttribute("success", "Department '" + updated.getName() + "' updated successfully!");
            return "redirect:/departments/" + updated.getId();
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/departments/" + id + "/edit";
        }
    }
    
    @PostMapping("/departments/{id}/delete")
    public String deleteDepartment(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            Department department = departmentService.getDepartmentById(id);
            departmentService.deleteDepartment(id);
            redirectAttributes.addFlashAttribute("success", "Department '" + department.getName() + "' deleted successfully!");
            return "redirect:/departments";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/departments/" + id;
        }
    }
    
    // Staff pages
    @GetMapping("/staff")
    public String listStaff(Model model) {
        List<Staff> staffMembers = departmentService.getAllStaff();
        model.addAttribute("staffMembers", staffMembers);
        model.addAttribute("totalStaff", staffMembers.size());
        return "staff/list";
    }
    
    @GetMapping("/staff/new")
    public String newStaffForm(Model model) {
        List<Department> departments = departmentService.getAllDepartments();
        model.addAttribute("staff", new CreateStaffDto());
        model.addAttribute("departments", departments);
        return "staff/new";
    }
    
    @PostMapping("/staff")
    public String createStaff(@Valid @ModelAttribute("staff") CreateStaffDto staff,
                             BindingResult result, RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "staff/new";
        }
        
        try {
            Staff created = departmentService.createStaff(staff);
            redirectAttributes.addFlashAttribute("success", "Staff member '" + created.getFullName() + "' created successfully!");
            return "redirect:/staff/" + created.getId();
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/staff/new";
        }
    }
    
    @GetMapping("/staff/{id}")
    public String viewStaff(@PathVariable Long id, Model model) {
        try {
            Staff staff = departmentService.getStaffById(id);
            model.addAttribute("staff", staff);
            return "staff/view";
        } catch (RuntimeException e) {
            return "redirect:/staff";
        }
    }
    
    @GetMapping("/staff/{id}/edit")
    public String editStaffForm(@PathVariable Long id, Model model) {
        try {
            Staff staff = departmentService.getStaffById(id);
            CreateStaffDto editDto = new CreateStaffDto();
            editDto.setUsername(staff.getUsername());
            editDto.setFullName(staff.getFullName());
            editDto.setEmail(staff.getEmail());
            editDto.setPhoneNumber(staff.getPhoneNumber());
            editDto.setAddress(staff.getAddress());
            editDto.setDepartmentId(staff.getDepartment().getId());
            
            List<Department> departments = departmentService.getAllDepartments();
            
            model.addAttribute("staff", editDto);
            model.addAttribute("staffId", id);
            model.addAttribute("departments", departments);
            return "staff/edit";
        } catch (RuntimeException e) {
            return "redirect:/staff";
        }
    }
    
    @PostMapping("/staff/{id}")
    public String updateStaff(@PathVariable Long id, 
                             @Valid @ModelAttribute("staff") CreateStaffDto staff,
                             BindingResult result, RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "staff/edit";
        }
        
        try {
            Staff updated = departmentService.updateStaff(id, staff);
            redirectAttributes.addFlashAttribute("success", "Staff member '" + updated.getFullName() + "' updated successfully!");
            return "redirect:/staff/" + updated.getId();
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/staff/" + id + "/edit";
        }
    }
    
    @PostMapping("/staff/{id}/delete")
    public String deleteStaff(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            Staff staff = departmentService.getStaffById(id);
            departmentService.deleteStaff(id);
            redirectAttributes.addFlashAttribute("success", "Staff member '" + staff.getFullName() + "' deleted successfully!");
            return "redirect:/staff";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/staff/" + id;
        }
    }
    
    // Dashboard
    @GetMapping("/admin/dashboard")
    public String adminDashboard(Model model) {
        long departmentCount = departmentService.getActiveDepartmentCount();
        List<Object[]> departmentStats = departmentService.getDepartmentCountByCategory();
        List<Object[]> staffStats = departmentService.getStaffCountByDepartmentCategory();
        
        model.addAttribute("departmentCount", departmentCount);
        model.addAttribute("departmentStats", departmentStats);
        model.addAttribute("staffStats", staffStats);
        return "admin/dashboard";
    }
}