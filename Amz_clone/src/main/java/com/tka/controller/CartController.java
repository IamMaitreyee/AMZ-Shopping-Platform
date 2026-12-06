package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Cart;
import com.tka.model.Product;
import com.tka.service.CartService;
import com.tka.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CartController {

	@Autowired
	CartService cartService;

	@Autowired
	ProductService productService;

	@PostMapping("/add-to-cart")
	public String addToCart(int productId, HttpSession session) {

		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		cartService.addToCart(customerId, productId);

		return "redirect:/allProducts";
	}

	@GetMapping("/myCart")
	public String getMyCart(
	        @RequestParam(value = "selectedCartIds", required = false)
	        List<Integer> selectedCartIds,
	        HttpSession session,
	        Model model) {

	    Integer customerId = (Integer) session.getAttribute("loginId");

	    if (customerId == null) {
	        return "redirect:/login";
	    }

	    List<Cart> cartItems = cartService.getCartItems(customerId);

	    for (Cart cart : cartItems) {
	        Product product = productService.getProductById(cart.getProductId());
	        cart.setProduct(product);
	    }

	    model.addAttribute("cartItems", cartItems);
	    model.addAttribute("selectedCartIds", selectedCartIds);

	    return "mycart";
	}

	@PostMapping("/remove-from-cart")
	public String removeFromCart(int cartId, HttpSession session) {

		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		cartService.removeFromCart(cartId);

		return "redirect:/myCart";
	}

	@PostMapping("/update-cart-quantity")
	public String updateCartQuantity(
	        @RequestParam int cartId,
	        @RequestParam int quantity,
	        @RequestParam(value = "selectedCartIds", required = false)
	        List<Integer> selectedCartIds,
	        HttpSession session) {

	    Integer customerId = (Integer) session.getAttribute("loginId");

	    if (customerId == null) {
	        return "redirect:/login";
	    }

	    cartService.updateCartQuantity(cartId, quantity, customerId);

	    if (selectedCartIds == null || selectedCartIds.isEmpty()) {
	        return "redirect:/myCart?selectedCartIds=" + cartId;
	    }

	    String selectedIds = selectedCartIds.stream()
	            .map(String::valueOf)
	            .collect(java.util.stream.Collectors.joining("&selectedCartIds="));

	    return "redirect:/myCart?selectedCartIds=" + selectedIds;
	}

	
}
