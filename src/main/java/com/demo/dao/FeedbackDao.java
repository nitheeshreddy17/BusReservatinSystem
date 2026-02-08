package com.demo.dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.demo.model.Feedback;
import com.demo.model.Reservation;

public interface FeedbackDao extends JpaRepository<Feedback, Long> {
	
	List<Feedback> findByReservation(Reservation reservation);
	boolean existsByReservation_ReservationId(Long reservationId);

}
