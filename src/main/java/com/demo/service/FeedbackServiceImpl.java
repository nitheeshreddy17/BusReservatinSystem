package com.demo.service;

import java.time.LocalDate;

import org.springframework.stereotype.Service;

import com.demo.dao.FeedbackDao;
import com.demo.dao.ReservationDao;
import com.demo.exception.ResourceNotFoundException;
import com.demo.model.Feedback;
import com.demo.model.Reservation;

@Service
public class FeedbackServiceImpl implements FeedbackService {
	
	
	private final FeedbackDao feedbackDao;
	private final ReservationDao reservationDao;
	
	

	public FeedbackServiceImpl(FeedbackDao feedbackDao, ReservationDao reservationDao) {
		super();
		this.feedbackDao = feedbackDao;
		this.reservationDao = reservationDao;
	}
	


	@Override
	public Feedback submitFeedback(Long reservationId, Feedback feedback) {
		// TODO Auto-generated method stub
		Reservation reservation = reservationDao.findById(reservationId)
				.orElseThrow(()->
				new ResourceNotFoundException("Reservation nnot found"));
		
		if(!reservation.isJourneyEnded()) {
			throw new RuntimeException("Journey not complete yet");
		}
		
		if (feedbackDao.existsByReservation_ReservationId(reservationId)) {
	        throw new RuntimeException("Feedback already submitted");
	    }
		
		feedback.setReservation(reservation);
		feedback.setFeedbackDate(LocalDate.now());
		
		return feedbackDao.save(feedback);

	}



	@Override
	public boolean feedbackExists(Long reservationId) {
		// TODO Auto-generated method stub
		return feedbackDao.existsByReservation_ReservationId(reservationId);
	}

}
