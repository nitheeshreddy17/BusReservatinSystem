package com.demo.service;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.demo.dao.AdminDao;
import com.demo.model.Admin;

@Service
public class AdminServiceImpl implements AdminService {

	private final AdminDao adminDao;
	private final BCryptPasswordEncoder passwordEncoder;

	public AdminServiceImpl(AdminDao adminDao, 
			BCryptPasswordEncoder passwordEncoder) {
		super();
		this.adminDao = adminDao;
		this.passwordEncoder = passwordEncoder;
	}

	@Override
	public Admin login(String username, String password) {
		// TODO Auto-generated method stub
		Admin admin = adminDao.findByUsername(username)
				.orElseThrow(()-> new RuntimeException("Admin not found"));
		
		if(!passwordEncoder.matches(password, admin.getPassword())) {
			throw new RuntimeException("Invaliid admin password");
		}
		
		return admin;
	}
	
	
	
	
}
