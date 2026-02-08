package com.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.demo.model.User;
import com.demo.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {
	
	
	private final UserService userService;

	public UserController(UserService userService) {
		super();
		this.userService = userService;
	}
	
	//registration page
	@GetMapping("/register")
	public String showRegisterPage(Model model) {
		model.addAttribute("user", new User());
		return "user_register"; // user_register.jsp
	}
	
	
	//Handle registration
	@PostMapping("/register")
	public String register(@ModelAttribute User user) {
		userService.register(user);
		return "redirect:/user/login";
	}
	
	//Login Page
	@GetMapping("/login")
	public String showLoginPage() {
		return "user_login"; //user_login.jsp
	}
	
	
	//handle login
	@PostMapping("/login")
	public String login(@RequestParam String username,
			@RequestParam String password,
			HttpSession session,
			Model model) {
		
		try {
			User user = userService.login(username, password);
			session.setAttribute("user", user);
			
			String redirectUrl =
		            (String) session.getAttribute("redirectAfterLogin");
		        session.removeAttribute("redirectAfterLogin");

		        if (redirectUrl != null) {
		            return "redirect:" + redirectUrl;
		        }
			
			return "redirect:/user/dashboard";
		}catch (RuntimeException e) {
			model.addAttribute("error", e.getMessage());
			return "user_login";
		}
		
	}
	
	
	//User dashboad
	@GetMapping("/dashboard")
	public String dashboard(HttpSession session) {
		
		if (session.getAttribute("user") == null) {
			return "redirect:/user/login";
		}
		
		return "user_dashboard"; // user_dashboard.jsp
		
	}
	
	//logout
	@PostMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/user/login";
	}

}
