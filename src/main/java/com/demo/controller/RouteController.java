package com.demo.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.demo.dao.ReservationDao;
import com.demo.model.Route;
import com.demo.service.RouteService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin/routes")
public class RouteController {

    private final ReservationDao reservationDao;
	
	
	private final RouteService routeService;

	public RouteController(RouteService routeService, ReservationDao reservationDao) {
		super();
		this.routeService = routeService;
		this.reservationDao = reservationDao;
	}
	
	
	//view all routes
	@GetMapping
	public String viewRoutes(Model model, HttpSession session) {
		
		
		model.addAttribute("routes", routeService.getAllRoutes());
		return "admin_routes"; // admin_routes.jsp
		
	}
	
	
	//add route from
	@GetMapping("/add")
	public String showAddRouteFrom(Model model, HttpSession session) {
		
		
		model.addAttribute("route", new Route());
		return "add_route"; // add_route.jsp
		
	}
	
	
	//save new route
	@PostMapping("/save")
	public String saveRoute(@ModelAttribute Route route,
			 HttpSession session) {
		
		routeService.createRoute(route);
		return "redirect:/admin/routes";
		
	}
	
	
	//show edit route from
	@GetMapping("/edit/{id}")
	public String showEditFrom(@PathVariable Long id,
			Model model,
			HttpSession session) {
		
		model.addAttribute("route", routeService.getRouteById(id));
		return "edit_route"; //edit_route.jsp
		
	}
	
	
	//update route
	@PostMapping("/update/{id}")
	public String updateRoute(@PathVariable Long id,
			@ModelAttribute Route route,
			HttpSession session) {
		
		routeService.updateRoute(id, route);
		return "redirect:/admin/routes";
		
	}
	
	
	//delete route
	@GetMapping("/delete/{id}")
	public String deleteRoute(@PathVariable Long id,
			HttpSession session) {
		
		routeService.deleteRoute(id);
		return "redirect:/admin/routes";
	}
	
	//suggestions
	@GetMapping("/suggestions")
	@ResponseBody
	public List<String> getRouteSuggestions(@RequestParam String keyword) {
	    return routeService.findPlaces(keyword);
	}

	
	

}
