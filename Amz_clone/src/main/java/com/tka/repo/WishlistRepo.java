package com.tka.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.tka.model.Wishlist;

@Repository
public interface WishlistRepo extends JpaRepository<Wishlist, Integer> {

	List<Wishlist> findByCustomerId(Integer customerId);

	Wishlist findByCustomerIdAndProductId(Integer customerId, int productId);

	boolean existsByCustomerIdAndProductId(int customerId, int productId);

	void deleteByCustomerIdAndProductId(int customerId, int productId);

	void deleteByIdAndCustomerId(int wishlistId, Integer customerId);

}
