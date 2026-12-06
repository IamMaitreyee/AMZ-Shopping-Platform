package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Product;
import com.tka.model.Wishlist;
import com.tka.service.ProductService;
import com.tka.service.WishlistService;

import jakarta.servlet.http.HttpSession;

@Controller
public class WishlistController {

    @Autowired
    private WishlistService wishlistService;

    @Autowired
    private ProductService productService;

    /**
     * Toggle a product in the logged-in customer's wishlist.
     * Adds it if absent; removes it if already saved.
     */
    @PostMapping("/add-to-wishlist")
    public String toggleWishlist(
            @RequestParam("productId") int productId,
            HttpSession session) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        if (wishlistService.isProductInWishlist(customerId, productId)) {
            wishlistService.removeProductFromWishlist(customerId, productId);
        } else {
            wishlistService.addToWishlist(customerId, productId);
        }

        return "redirect:/allProducts";
    }

    @GetMapping("/my-wishlist")
    public String getMyWishlist(HttpSession session, Model model) {
        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        List<Wishlist> wishlistItems =
                wishlistService.getWishlistItems(customerId);

        for (Wishlist item : wishlistItems) {
            Product product = productService.getProductById(item.getProductId());
            item.setProduct(product);
        }

        model.addAttribute("wishlistItems", wishlistItems);
        return "myWishlist";
    }

    /**
     * Remove an item from the wishlist page.
     * The service should verify the wishlist entry belongs to this customer.
     */
    @PostMapping("/remove-from-wishlist")
    public String removeFromWishlist(
            @RequestParam("wishlistId") int wishlistId,
            HttpSession session) {

        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            return "redirect:/login";
        }

        wishlistService.removeFromWishlist(wishlistId, customerId);
        return "redirect:/my-wishlist";
    }
}