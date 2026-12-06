package com.tka.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.model.Customer;
import com.tka.repo.CustomerRepo;

@Service
public class CustomerService {

	@Autowired
	CustomerRepo customerRepo;

	public Customer verifyLoginCred(String username, String password) {
		return customerRepo.findByUsernameAndPassword(username, password);

	}

	public Customer addStudent(Customer c) {
		return customerRepo.save(c);
	}

	public Customer getCustomerById(Integer id) {
		return customerRepo.findById(id).orElse(null);
	}

	public void updateProfile(Integer id, Customer c) {

		Customer oldCustomer = customerRepo.findById(id).orElse(null);

		if (oldCustomer != null) {
			oldCustomer.setName(c.getName());
			oldCustomer.setEmail(c.getEmail());
			oldCustomer.setMobile(c.getMobile());
			oldCustomer.setAddress(c.getAddress());

			customerRepo.save(oldCustomer);

		}
	}

	public boolean updatePassword(Integer id, String currentPassword, String newPassword, String confirmPassword) {

		Customer oldCustomer = customerRepo.findById(id).orElse(null);

		if (oldCustomer == null) {
			return false;
		}

		// Validate current password
		if (!oldCustomer.getPassword().equals(currentPassword)) {
			return false;
		}

		// Validate new password
		if (newPassword == null || newPassword.length() < 6) {
			return false;
		}

		// Validate confirm password
		if (!newPassword.equals(confirmPassword)) {
			return false;
		}

		// Update password
		oldCustomer.setPassword(newPassword);
		customerRepo.save(oldCustomer);

		return true;
	}

}
