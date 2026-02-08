package com.demo.dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.demo.model.Route;

public interface RouteDao extends JpaRepository<Route, Long> {
	
	@Query("SELECT DISTINCT r.routeFrom FROM Route r WHERE r.routeFrom LIKE %:keyword%")
	List<String> findFromPlaces(@Param("keyword") String keyword);

	@Query("SELECT DISTINCT r.routeTo FROM Route r WHERE r.routeTo LIKE %:keyword%")
	List<String> findToPlaces(@Param("keyword") String keyword);


}
