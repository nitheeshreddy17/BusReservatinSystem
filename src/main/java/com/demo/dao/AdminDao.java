package com.demo.dao;

import java.util.Optional;

import org.springframework.context.annotation.EnableAspectJAutoProxy;
import org.springframework.data.jpa.repository.JpaRepository;

import com.demo.model.Admin;

public interface AdminDao extends JpaRepository<Admin, Long> {
	
	Optional<Admin> findByUsername(String username);

}
