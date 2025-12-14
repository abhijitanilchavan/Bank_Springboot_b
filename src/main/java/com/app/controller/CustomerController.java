package com.app.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.app.model.Customer;
import com.app.repository.CustomerRepository;
import com.app.servicei.CustomerServiceI;

@Controller
public class CustomerController {

   
	
	@Autowired
	CustomerServiceI  CustomerServiceI ;

   
	
	@RequestMapping("/")
	public String homepage() {
		return "home";
	}
	
	@RequestMapping("/addpage")
	public String addcustomerpage() {
		return "add-customer";
	}
	@RequestMapping("/save")
	public String adeddcustomer(@ModelAttribute Customer c ) {
		System.out.println(c);
		CustomerServiceI.savedata(c);
		return "adedd";
	}
	@RequestMapping("/viewpage")
	public String viewpage(@ModelAttribute Customer c,Model m) {
		System.out.println(c);
		List<Customer> alldata = CustomerServiceI.alldata();
		m.addAttribute("d", alldata);
		return "view-page";
	}
	
	@RequestMapping("/delete")
	public String deletedata(@RequestParam("id") int id,Model m) {
		CustomerServiceI.delete(id);
		List<Customer> alldata = CustomerServiceI.alldata();
		m.addAttribute("d", alldata);
		return "view-page";
	}
	
	@RequestMapping("/see")
	public String singledatashow(@RequestParam("id") int id,Model m) {
		Customer getsingledata = CustomerServiceI.getsingledata(id);
		m.addAttribute("cd", getsingledata);
		
		return "see";
		
	}
	
	@RequestMapping("/withdrawloginpage")
	public String withdrawLoginpage() {
		
		return "with-drawLogin";
	}
	
	double withdrawls=1000;
	
	
	@RequestMapping("/withdrawpage")
	public String withdrawpage(@RequestParam("username") String username,@RequestParam("password") String password,Model m) {
		Customer login = CustomerServiceI.login(username, password);
		System.out.println(withdrawls);
		m.addAttribute("cd", login);
		m.addAttribute("w", withdrawls);
		return "with-draw";
	}
	
	
	
	@RequestMapping("/saved")
	public String withdrawsucess(@RequestParam("id") int id,
	                             @RequestParam("withdrawls") double withdrawls,
	                             Model m) {

	    Customer c = CustomerServiceI.getsingledata(id);
	    if(c != null) {
	        double newDeposite = c.getDeposite() - withdrawls;
	        c.setDeposite(newDeposite);
	        CustomerServiceI.savedata(c);
	        m.addAttribute("message", "Withdrawal successful!");
	    } else {
	        m.addAttribute("message", "Customer not found!");
	    }
	    return "withdrawmsg";
	}
	
	double newdepo=00;
	
	@RequestMapping("/depositeloginpage")
	public String depositeloginpage() {
		
		return "deposite-Login";
	}
	
	@RequestMapping("/depositepage")
	public String depositepage(@RequestParam("username") String username,@RequestParam("password") String password,Model m) {
		Customer login = CustomerServiceI.login(username, password);
		m.addAttribute("cd", login);
		m.addAttribute("w", newdepo);
		return "deposite";
	}

	@RequestMapping("/saveddepo")
	public String deposucess(@RequestParam("id") int id,@RequestParam("newdepo") double newdepo,Model m) {
		
		 Customer c = CustomerServiceI.getsingledata(id);
		    if(c != null) {
		        double newDeposite = c.getDeposite() + newdepo;
		        c.setDeposite(newDeposite);
		        CustomerServiceI.savedata(c);
		        m.addAttribute("message", "Deposite successful!");
		    } else {
		        m.addAttribute("message", "Customer not found!");
		    }
		
		return"withdrawmsg";
	}
	
	@RequestMapping("/edit")
	public String editpage(@RequestParam("id") int id,Model m) {
		Customer getsingledata = CustomerServiceI.getsingledata(id);
		m.addAttribute("cd", getsingledata);
		return "edit";
	}
	
	@RequestMapping("/searchbyname")
	public String namebysort(@RequestParam("name") String name,Model m) {
		List<Customer> searchname = CustomerServiceI.searchname(name);
		m.addAttribute("d", searchname);
		return "view-page";
		
		
	}
	

	
	

}
