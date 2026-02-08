package com.demo.service;

import java.util.List;

import com.demo.model.Reservation;

public interface ReservationService {

	Reservation bookReservation(Reservation reservation);

	void cancelReservation(Long reservationId);

	Reservation getRservationById(long reservationId);

	List<Reservation> getAllReservations();

	List<Reservation> getReservationsByUser(Long userId);

}
