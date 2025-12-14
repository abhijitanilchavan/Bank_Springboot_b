package com.app.serviceimp;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.app.model.Customer;
import com.app.repository.CustomerRepository;
import com.app.servicei.CustomerServiceI;

@Service
public class CustomerServiceImp implements CustomerServiceI {
	
	@Autowired
	CustomerRepository CustomerRepository;

	@Override
	public void savedata(Customer c) {
		CustomerRepository.save(c);
		
		
	}

	@Override
	public List<Customer> alldata() {
		
		return (List<Customer>) CustomerRepository.findAll();
	}

	@Override
	public void delete(int id) {
		CustomerRepository.deleteById(id);
	}

	@Override
	public Customer getsingledata(int id) {
		
		return  CustomerRepository.findById(id).get();
	}

	@Override
	public Customer login(String username, String password) {
		
		return CustomerRepository.findByUsernameAndPassword(username, password);
	}

	@Override
	public List<Customer> searchname(String name) {
		// TODO Auto-generated method stub
		return CustomerRepository.findByName(name);
	}

	


		
	}

	

	

	


