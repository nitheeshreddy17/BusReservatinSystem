package com.demo.service;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.demo.dao.UserDao;
import com.demo.model.User;

@Service
public class UserServiceImpl implements UserService {
	
	
	private final UserDao userDao;
	private final BCryptPasswordEncoder passwordEncoder;
	
	
	public UserServiceImpl(UserDao userDao,
			BCryptPasswordEncoder passwordEncoder) {
		super();
		this.userDao = userDao;
		this.passwordEncoder = passwordEncoder;
	}

	@Override
	public User register(User user) {
		// TODO Auto-generated method stub
		user.setPassword(
				passwordEncoder.encode(user.getPassword())
				);
		return userDao.save(user);
	}

	@Override
	public User login(String username, String password) {
		
		User user = userDao.findByUsername(username)
				.orElseThrow(() -> new RuntimeException("User not found"));
		
		if(!passwordEncoder.matches(password, user.getPassword())) {
			throw new RuntimeException("Invalid password");
		}
		
		return user;
	}

}
