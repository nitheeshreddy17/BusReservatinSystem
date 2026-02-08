package com.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.demo.model.Admin;
import com.demo.service.AdminService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {

	private final AdminService adminService;

	public AdminController(AdminService adminService) {

		this.adminService = adminService;
	}


	// admin login page
	@GetMapping("/login")
	public String showLoginPage() {
		return "admin_login"; // admin_login.jsp
	}

	// handle admin page
	

	// Admin dashboard
	@GetMapping("/dashboard")
	public String dashboard(HttpSession session) {

		return "admin_dashboard"; // admin_dashboard.jsp

	}

	// logout
//	@PostMapping("/logout")
//	public String logout(HttpSession session) {
//
//		session.invalidate();
//		return "redirect:/admin/login";
//	}

}