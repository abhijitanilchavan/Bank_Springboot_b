package com.app.servicei;

import java.util.List;

import com.app.model.Customer;

public interface CustomerServiceI {
	
	public void savedata(Customer c);
	public List<Customer> alldata();
	public void delete(int id);
	public Customer getsingledata(int id);
	public Customer login(String username,String password);
    public List<Customer> searchname(String name);
}
