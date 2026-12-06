package com.tka.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.tka.model.Cart;

@Repository
public interface CartRepo extends JpaRepository<Cart, Integer> {

	 List<Cart> findByCustomerId(int customerId);

	 Cart findByCustomerIdAndProductId(int customerId, int productId);
	 
	 void deleteByCustomerId(int customerId);
}
