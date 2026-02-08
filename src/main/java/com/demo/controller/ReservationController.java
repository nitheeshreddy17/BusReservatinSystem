package com.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.demo.model.Reservation;
import com.demo.model.User;
import com.demo.service.ReservationService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/reservations")
public class ReservationController {

	private final ReservationService reservationService;

	public ReservationController(ReservationService reservationService) {
		super();
		this.reservationService = reservationService;
	}

	// check user login
	private User getLoggedInUser(HttpSession session) {

		return (User) session.getAttribute("user");
	}

	// view user reservation
	@GetMapping
	public String viewReservations(HttpSession session, Model model) {

		User user = getLoggedInUser(session);
		if (user == null) {
			session.setAttribute("redirectAfterLogin", "/reservations");
			return "redirect:/user/login";
		}

		model.addAttribute("reservations", reservationService.getReservationsByUser(user.getUserId()));

		return "user_reservations"; // user_reservations.jsp

	}

	// show booking form
	@GetMapping("/book")
	public String showBookingForm(@RequestParam(name = "busId", required = false) Long busId, HttpSession session, Model model) {

		User user = getLoggedInUser(session);
		if (user == null) {
			 session.setAttribute(
			            "redirectAfterLogin",
			            "/reservations/book?busId=" + busId
			        );
			return "redirect:/user/login";
		}
		
		if(busId == null) {
			return "redirect:/buses/search";
		}

		model.addAttribute("busId", busId);
		model.addAttribute("reservation", new Reservation());
		return "book_ticket"; // book_ticket.jsp

	}

	// Book reservation
	@PostMapping("/book")
	public String bookReservation(@ModelAttribute Reservation reservation, HttpSession session, Model model) {

		User user = getLoggedInUser(session);

		if (user == null) {
			return "redirect:/user/login";
		}

		try {
			reservation.setUser(user);
			reservationService.bookReservation(reservation);
			session.setAttribute("success", "Ticket booked successfully!");

			return "redirect:/reservations";
		} catch (RuntimeException e) {
			model.addAttribute("error", e.getMessage());
			Long busId = reservation.getBus().getBusId();
			return "redirect:/reservations/book?busId=" + busId;
		}
	}

	// cancel reservation
	@PostMapping("/cancel/{id}")
	public String cancelReservation(@PathVariable Long id, HttpSession session) {

		User user = getLoggedInUser(session);
		if (user == null) {
			return "redirect:/user/login";
		}

		reservationService.cancelReservation(id);
		session.setAttribute("success", "Reservation cancelled successfully!");
		return "redirect:/reservations";

	}

}
