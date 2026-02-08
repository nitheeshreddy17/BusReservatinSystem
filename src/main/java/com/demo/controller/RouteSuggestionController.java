package com.demo.controller;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.demo.service.RouteService;

@RestController
public class RouteSuggestionController {
	
	
	private final RouteService routeService;

    public RouteSuggestionController(RouteService routeService) {
        this.routeService = routeService;
    }

    @GetMapping("/routes/suggestions")
    @ResponseBody
    public List<String> getSuggestions(@RequestParam String keyword) {
        return routeService.findPlaces(keyword);
    }
}
