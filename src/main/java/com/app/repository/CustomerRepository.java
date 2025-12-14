package com.app.repository;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.app.model.Customer;

public interface CustomerRepository  extends CrudRepository<Customer, Integer> {
	
	
	public Customer findByUsernameAndPassword(String username,String password);
    public List<Customer> findByName(String name);
	

	
}
