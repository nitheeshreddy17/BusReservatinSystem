package com.demo.service;

import java.util.List;


import com.demo.model.Route;

public interface RouteService  {

	Route createRoute(Route route);

	Route updateRoute(Long routeId, Route route);

	void deleteRoute(Long routeId);

	Route getRouteById(Long routeId);

	List<Route> getAllRoutes();
	
	List<String> findPlaces(String keyword);


}
