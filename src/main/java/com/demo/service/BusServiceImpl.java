package com.demo.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.demo.dao.BusDao;
import com.demo.model.Bus;

@Service
public class BusServiceImpl implements BusService{
	
	private final BusDao busDao;
	
	

	public BusServiceImpl(BusDao busDao) {
		super();
		this.busDao = busDao;
	}

	@Override
	public Bus saveBus(Bus bus) {
		// TODO Auto-generated method stub
		bus.setAvailableSeats(bus.getSeats());
		return busDao.save(bus);
	}

	@Override
	public void deleteBus(Long busId) {
		// TODO Auto-generated method stub
		busDao.deleteById(busId);
		
	}

	@Override
	public List<Bus> getAllBuses() {
		// TODO Auto-generated method stub
		return busDao.findAll();
	}

	@Override
	public List<Bus> searchBuses(String from, String to) {
		// TODO Auto-generated method stub
		return busDao.findByRoute_RouteFromAndRoute_RouteTo(from, to);
	}

}
