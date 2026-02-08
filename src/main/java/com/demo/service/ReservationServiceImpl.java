package com.demo.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.demo.dao.BusDao;
import com.demo.dao.ReservationDao;
import com.demo.dao.UserDao;
import com.demo.exception.ResourceNotFoundException;
import com.demo.model.Bus;
import com.demo.model.Reservation;
import com.demo.model.User;



@Service
@Transactional
public class ReservationServiceImpl implements ReservationService {
	
	
	private final ReservationDao reservationDao;
	private final BusDao busDao;
	private final UserDao userDao;
	
	
	
	

	public ReservationServiceImpl(ReservationDao reservationDao, BusDao busDao, UserDao userDao) {
		super();
		this.reservationDao = reservationDao;
		this.busDao = busDao;
		this.userDao = userDao;
	}

	@Override
	public Reservation bookReservation(Reservation reservation) {
		//Fetch Bus
		Bus bus = busDao.findById(
				reservation.getBus().getBusId()
				).orElseThrow(()->
				new ResourceNotFoundException("Bus not found"));
		
		//Fetch User
		User user = userDao.findById(
				reservation.getUser().getUserId()
				).orElseThrow(()->
				new ResourceNotFoundException("User not found"));
		
		int requestedSeats = reservation.getSeatsRequested();
		
		//Seat avaliability check
		if (bus.getAvailableSeats() < requestedSeats) {
			throw new RuntimeException("Not enough seats avaliable");
		}
		
		//reduce seats
		bus.setAvailableSeats(bus.getAvailableSeats() - requestedSeats);
		
		
		//set reservation details
		reservation.setBus(bus);
		reservation.setUser(user);
		reservation.setReservationStatus("CONFIRMED");
		
		//save reservation
		busDao.save(bus);
		return reservationDao.save(reservation);
	}

	@Override
	public void cancelReservation(Long reservationId) {
		// TODO Auto-generated method stub
		Reservation reservation = reservationDao.findById(reservationId)
				.orElseThrow(()->
				new ResourceNotFoundException("Reservation not found"));
		
		if ("CANCELLED".equals(reservation.getReservationStatus())) {
	        return;
	    }
		
		Bus bus = reservation.getBus();
		
		//Add seats back
		bus.setAvailableSeats(
				bus.getAvailableSeats() + reservation.getSeatsRequested());
		
		reservation.setReservationStatus("CANCELLED");
		busDao.save(bus);
		reservationDao.save(reservation);
		
	}

	@Override
	public Reservation getRservationById(long reservationId) {
		// TODO Auto-generated method stub
		return reservationDao.findById(reservationId)
				.orElseThrow(()->
				new ResourceNotFoundException("Reservation not found"));
	}

	@Override
	public List<Reservation> getAllReservations() {
		// TODO Auto-generated method stub
		return reservationDao.findAll();
	}

	@Override
	public List<Reservation> getReservationsByUser(Long userId) {
		// TODO Auto-generated method stub
		User user = userDao.findById(userId)
				.orElseThrow(()->
				new ResourceNotFoundException("User not found"));
		return reservationDao.findByUser(user);
	}

}
