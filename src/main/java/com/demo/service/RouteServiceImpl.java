package com.demo.service;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Stream;

import org.springframework.stereotype.Service;
import com.demo.dao.AdminDao;
import com.demo.dao.RouteDao;
import com.demo.exception.ResourceNotFoundException;
import com.demo.model.Route;

@Service
public class RouteServiceImpl implements RouteService {
	
	
	private final RouteDao routeDao;
	

	public RouteServiceImpl(RouteDao routeDao) {
		this.routeDao = routeDao;
	}

	@Override
	public Route createRoute(Route route) {
		// TODO Auto-generated method stub
		return routeDao.save(route);
	}

	@Override
	public Route updateRoute(Long routeId, Route route) {
		// TODO Auto-generated method stub
		Route existingRoute = routeDao.findById(routeId)
				.orElseThrow(() -> new ResourceNotFoundException("Route not found"));
		
		existingRoute.setRouteFrom(route.getRouteFrom());
		existingRoute.setRouteTo(route.getRouteTo());
		existingRoute.setDistance(route.getDistance());
		
		return routeDao.save(existingRoute);
	}

	@Override
	public void deleteRoute(Long routeId) {
		// TODO Auto-generated method stub
		Route route = routeDao.findById(routeId)
				.orElseThrow(()->
						new ResourceNotFoundException("Route not found"));
		routeDao.delete(route);
		
	}

	@Override
	public Route getRouteById(Long routeId) {
		// TODO Auto-generated method stub
		return routeDao.findById(routeId)
				.orElseThrow(() ->
				new ResourceNotFoundException("Route not found"));
	}

	@Override
	public List<Route> getAllRoutes() {
		// TODO Auto-generated method stub
		return routeDao.findAll();
	}

	@Override
    public List<String> findPlaces(String keyword) {
        List<String> from = routeDao.findFromPlaces(keyword);
        List<String> to = routeDao.findToPlaces(keyword);

        return Stream.concat(from.stream(), to.stream())
                     .distinct()
                     .toList();
    }

}
