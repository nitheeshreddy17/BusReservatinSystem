package com.demo.service;

import com.demo.model.Feedback;

public interface FeedbackService {
	
	Feedback submitFeedback(Long reservationId, Feedback feedback);
	boolean feedbackExists(Long reservationId);
}
