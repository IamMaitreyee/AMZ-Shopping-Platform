
package com.tka.service;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.model.Cart;
import com.tka.repo.CartRepo;

@Service
public class CartService {

    private static final Logger logger =
            LoggerFactory.getLogger(CartService.class);

    @Autowired
    CartRepo cartRepo;

    public void addToCart(int customerId, int productId) {

        logger.info("Adding product to cart");

        Cart cart = cartRepo.findByCustomerIdAndProductId(customerId, productId);

        if (cart != null) {
            cart.setQuantity(cart.getQuantity() + 1);
            cartRepo.save(cart);
        } else {
            Cart newCart = new Cart(customerId, productId, 1);
            cartRepo.save(newCart);
        }
    }

    public List<Cart> getCartItems(int customerId) {

        logger.info("Fetching cart items");

        return cartRepo.findByCustomerId(customerId);
    }

    public void removeFromCart(int cartId) {

        logger.info("Removing item from cart");

        cartRepo.deleteById(cartId);
    }

    public void updateCartQuantity(int cartId, int quantity, Integer customerId) {

        logger.info("Updating cart quantity");

        if (quantity < 1 || quantity > 10) {
            throw new RuntimeException("Invalid quantity");
        }

        Cart cart = cartRepo.findById(cartId).orElse(null);

        if (cart != null && cart.getCustomerId() == customerId) {
            cart.setQuantity(quantity);
            cartRepo.save(cart);
        }
    }
}
