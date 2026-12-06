package com.tka.service;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tka.model.Wishlist;
import com.tka.repo.WishlistRepo;

@Service
public class WishlistService {

    @Autowired
    private WishlistRepo wishlistRepo;

    @Transactional
    public void addToWishlist(Integer customerId, int productId) {
        Wishlist existing =
                wishlistRepo.findByCustomerIdAndProductId(customerId, productId);

        if (existing == null) {
            Wishlist wishlist = new Wishlist(customerId, productId);
            wishlistRepo.save(wishlist);
        }
    }

    @Transactional(readOnly = true)
    public List<Wishlist> getWishlistItems(Integer customerId) {
        return wishlistRepo.findByCustomerId(customerId);
    }

    @Transactional
    public void removeFromWishlist(int wishlistId, Integer customerId) {
        wishlistRepo.deleteByIdAndCustomerId(wishlistId, customerId);
    }

    @Transactional(readOnly = true)
    public boolean isProductInWishlist(int customerId, int productId) {
        return wishlistRepo.existsByCustomerIdAndProductId(customerId, productId);
    }

    @Transactional
    public void removeProductFromWishlist(int customerId, int productId) {
        wishlistRepo.deleteByCustomerIdAndProductId(customerId, productId);
    }

    @Transactional(readOnly = true)
    public Set<Integer> getProductIdsForCustomer(Integer customerId) {
        return wishlistRepo.findByCustomerId(customerId)
                .stream()
                .map(Wishlist::getProductId)
                .collect(Collectors.toSet());
    }
}