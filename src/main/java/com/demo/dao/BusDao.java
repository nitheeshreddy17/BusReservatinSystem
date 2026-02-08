package com.demo.dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.demo.model.Bus;
import com.demo.model.Route;

public interface BusDao extends JpaRepository<Bus, Long> {
	
	List<Bus> findByRoute(Route route);
	
	List<Bus> findByRoute_RouteFromAndRoute_RouteTo(String routeFrom, String routeTo);

}
