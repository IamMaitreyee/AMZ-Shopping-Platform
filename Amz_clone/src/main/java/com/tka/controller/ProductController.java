package com.tka.controller;

import java.util.Collections;
import java.util.List;
import java.util.Set;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Product;
import com.tka.service.ProductService;
import com.tka.service.WishlistService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private WishlistService wishlistService;

    @GetMapping("/get-product-by-category/{category}")
    public String getProductByCategory(
            @PathVariable String category,
            Model model,
            HttpSession session) {

        List<Product> products = productService.getProductsByCategory(category);

        model.addAttribute("products", products);
        model.addAttribute("category", category);
        addWishlistProductIdsToModel(session, model);

        return "products";
    }

    @GetMapping("/allProducts")
    public String getAllProducts(Model model, HttpSession session) {
        List<Product> products = productService.getAllProducts();

        model.addAttribute("products", products);
        model.addAttribute("category", "All Products");
        addWishlistProductIdsToModel(session, model);

        return "products";
    }

    @GetMapping("/search")
    public String searchProducts(
            @RequestParam(required = false) String keyword,
            Model model,
            HttpSession session) {

        List<Product> products = productService.searchProducts(keyword);

        model.addAttribute("products", products);
        model.addAttribute("category", "Search Results");
        model.addAttribute("keyword", keyword);
        addWishlistProductIdsToModel(session, model);

        return "products";
    }

    private void addWishlistProductIdsToModel(HttpSession session, Model model) {
        Integer customerId = (Integer) session.getAttribute("loginId");

        if (customerId == null) {
            model.addAttribute("wishlistProductIds", Collections.emptySet());
            return;
        }

        Set<Integer> wishlistProductIds =
                wishlistService.getProductIdsForCustomer(customerId);

        model.addAttribute("wishlistProductIds", wishlistProductIds);
    }
}