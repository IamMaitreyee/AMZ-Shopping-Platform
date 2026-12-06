package com.tka.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.model.Product;
import com.tka.repo.ProductRepo;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Service
public class ProductService {
	
	private static final Logger logger =
	        LoggerFactory.getLogger(ProductService.class);

	@Autowired
	ProductRepo productRepo;
	
	public List<Product> getProductsByCategory(String category) {
        logger.info("Fetching products by category");
	    return productRepo.findByCategory(category);
	}

	public List<Product> getAllProducts() {
        logger.info("Fetching all products");
	    return productRepo.findAll();
	}
	
	public Product getProductById(int id) {
        logger.info("Fetching product by ID: {}", id);
	    return productRepo.findById(id).orElse(null);
	}
	
	public List<Product> searchProducts(String keyword) {
        logger.info("Searching products");
	    return productRepo.findByProductNameContainingIgnoreCase(keyword);

	}
}
