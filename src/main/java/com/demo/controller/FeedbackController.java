package com.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.demo.model.Feedback;
import com.demo.model.User;
import com.demo.service.FeedbackService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/feedback")
public class FeedbackController {
	
	private final FeedbackService feedbackService;

	public FeedbackController(FeedbackService feedbackService) {
		this.feedbackService = feedbackService;
	}
	
	//show feedback form
	@GetMapping("/{reservationId}")
	public String showFeedbackForm(@PathVariable Long reservationId,
			HttpSession session,
			Model model) {
		
		User user = (User) session.getAttribute("user");
		if (user ==null) {
			session.setAttribute(
	                "redirectAfterLogin",
	                "/feedback/" + reservationId
	            );
			return "redirect:/user/login";
		}
		
		if (feedbackService.feedbackExists(reservationId)) {
            return "redirect:/reservations";
        }
		
		model.addAttribute("feedback", new Feedback());
		model.addAttribute("reservationId", reservationId);
		
		return "feedback_form"; // feedback_form.jsp
		
	}
	
	
	//submit feedback
	@PostMapping("/{reservationId}")
	public String submitFeedback(@PathVariable Long reservationId,
			@ModelAttribute Feedback feedback,
			HttpSession session,
			Model model) {
		
		User user = (User) session.getAttribute("user");
		if(user == null) {
			
			return "redirect:/user/login";
		}
		
		try {
			feedbackService.submitFeedback(reservationId, feedback);
			return "redirect:/reservations";
		}catch(RuntimeException e) {
			model.addAttribute("error",e.getMessage());
			return "feedback_form";
		}
		
	}

}
