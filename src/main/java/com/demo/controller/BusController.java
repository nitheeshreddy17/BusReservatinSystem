package com.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.demo.model.Bus;
import com.demo.service.BusService;
import com.demo.service.RouteService;

import jakarta.servlet.http.HttpSession;

@Controller
public class BusController {

	private final BusService busService;
	private final RouteService routeService;

	public BusController(BusService busService, RouteService routeService) {
		super();
		this.busService = busService;
		this.routeService = routeService;
	}
	
	
	/* ====================== ADMIN SIDE ====================*/
	
	//view all buses (admin)
	@GetMapping("/admin/buses")
	public String viewBuses(HttpSession session, Model model) {
		
		
		model.addAttribute("buses", busService.getAllBuses());
		return "admin_buses";
		
	}
	
	
	//show add bus form
	@GetMapping("/admin/buses/add")
	public String showAddBusForm(HttpSession session, Model model) {
		
		
		model.addAttribute("bus", new Bus());
		model.addAttribute("routes", routeService.getAllRoutes());
		return "add_bus"; //add_bus.jsp
		
	}
	
	//save bus
	@PostMapping("/admin/buses/save")
	public String saveBus(@ModelAttribute Bus bus,
			HttpSession session) {
		
		busService.saveBus(bus);
		return "redirect:/admin/buses";
		
	}
	
	
	//delete bus
	@GetMapping("/admin/buses/delete/{id}")
	public String deletBus(@PathVariable Long id,
			HttpSession session) {
		
		busService.deleteBus(id);
		return "redirect:/admin/buses";
	}
	
	/* ========================= USER SIDE =================== */
	
	//search buses
	@GetMapping("/buses/search")
	public String showSearchForm() {
	    return "search_buses";   // JSP that asks from & to
	}

	
	//view available buses by route
	@GetMapping("/buses/results")
	public String searchBuses(@RequestParam String from,
			@RequestParam String to,
			Model model) {
		
		model.addAttribute("buses", busService.searchBuses(from, to));
		
		return "available_buses"; //available_buses.jsp
		
	}
	
	
	
	
}
