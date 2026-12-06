package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import com.tka.service.AmzService;

@Controller
public class AmzController {

	@Autowired
	AmzService amzService;
	
	@GetMapping("/")
	public String getIndexPage() {
		return "index";
	}
	
	/*
	 * @GetMapping("/login") public String getLoginPage() {
	 * System.err.println("user requested for login page..."); return "login"; }
	 */
	
	
	
	
	
	 
	
	
	
	
}
	

