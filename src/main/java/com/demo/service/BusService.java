package com.demo.service;

import java.util.List;

import com.demo.model.Bus;

public interface BusService {

	Bus saveBus(Bus bus);

	void deleteBus(Long busId);

	List<Bus> getAllBuses();

	List<Bus> searchBuses(String from, String to);

}
