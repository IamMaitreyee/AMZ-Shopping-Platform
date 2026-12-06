package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Customer;
import com.tka.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

	@Autowired
	CustomerService customerService;

	@GetMapping("/login")
	public String getLoginPage() {
		System.err.println("user requested for login page...");
		return "login";
	}

	@GetMapping("verify-login")
	public String verifyLoginCred(String username, String password, Model model, HttpSession session) {

		Customer c = customerService.verifyLoginCred(username, password);

		if (c != null) {
			session.setAttribute("loginId", c.getId());
			if (c.getUsername().contentEquals("admin"))
				session.setAttribute("role", "admin");
			else
				session.setAttribute("role", "user");

			model.addAttribute("msg", username + ": Login successfull...");
			return "home";
		} else {
			model.addAttribute("msg", username + ": Login failed!!!");
			return "login";
		}
	}

	@GetMapping("/register-page")
	public String getRegisterPage() {
		return "register";
	}

	@PostMapping("/register")
	public String registerCustomer(@ModelAttribute Customer customer, Model model) {
		customerService.addStudent(customer);
		model.addAttribute("msg", "Registration successful. You can now log in.");
		return "login";
	}

	@GetMapping("/profile")
	public String getProfilePage(HttpSession session, Model model) {
		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		Customer customer = customerService.getCustomerById(customerId);

		if (customer == null) {
			session.invalidate();
			return "redirect:/login";
		}

		model.addAttribute("customer", customer);
		return "profile";
	}

	@GetMapping("/home")
	public String getHomePage() {
		return "home";
	}

	@GetMapping("/edit-profile")
	public String editProfile(HttpSession session, Model model) {
		Integer id = (Integer) session.getAttribute("loginId");

		if (id == null) {
			return "redirect:/login";
		}

		Customer customer = customerService.getCustomerById(id);

		if (customer == null) {
			session.invalidate();
			return "redirect:/login";
		}

		model.addAttribute("customer", customer);
		return "editProfile";
	}

	@PostMapping("/update-profile")
	public String updateProfile(HttpSession session, Customer formCustomer, Model model) {

		Integer id = (Integer) session.getAttribute("loginId");

		if (id == null) {
			return "redirect:/login";
		}

		customerService.updateProfile(id, formCustomer);

		model.addAttribute("customer", customerService.getCustomerById(id));
		model.addAttribute("msg", "Profile updated successfully.");
		return "editProfile";
	}

	@PostMapping("/update-password")
	public String updatePassword(@RequestParam String currentPassword, @RequestParam String newPassword,
			@RequestParam String confirmPassword, HttpSession session, Model model) {

		Integer id = (Integer) session.getAttribute("loginId");

		if (id == null) {
			return "redirect:/login";
		}

		if (newPassword == null || newPassword.length() < 6) {
			model.addAttribute("msg", "New password must be at least 6 characters.");
		} else if (!newPassword.equals(confirmPassword)) {
			model.addAttribute("msg", "New password and confirmation do not match.");
		} else {
			boolean updated = customerService.updatePassword(id, currentPassword, newPassword, confirmPassword);

			model.addAttribute("msg", updated ? "Password updated successfully." : "Current password is incorrect.");
		}

		model.addAttribute("customer", customerService.getCustomerById(id));
		return "editProfile";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {

		session.invalidate();

		return "redirect:/login";
	}

}
