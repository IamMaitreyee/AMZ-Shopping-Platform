package com.tka.repo;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.tka.model.Orders;

@Repository
public interface OrderRepo extends JpaRepository<Orders, Integer> {

	List<Orders> findByCustomerIdOrderByIdDesc(Integer customerId);

	Optional<Orders> findFirstByCustomerIdOrderByIdDesc(Integer customerId);
	


}
