
package com.tka.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Cart;
import com.tka.model.Customer;
import com.tka.model.Orders;
import com.tka.model.Product;
import com.tka.service.CartService;
import com.tka.service.CustomerService;
import com.tka.service.EmailService;
import com.tka.service.OrderService;
import com.tka.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
public class OrderController {

	@Autowired
	OrderService orderService;

	@Autowired
	CustomerService customerService;

	@Autowired
	ProductService productService;

	@Autowired
	CartService cartService;

	@Autowired
	EmailService emailService;

	// Buy Now - Direct GET
	@GetMapping("/buy-now")
	public String buyNow(HttpSession session, Model model) {

		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		Customer customer = customerService.getCustomerById(customerId);

		List<Cart> cartItems = cartService.getCartItems(customerId);

		if (cartItems.isEmpty()) {
			return "redirect:/myCart";
		}

		List<Integer> selectedCartIds = new ArrayList<>();

		for (Cart item : cartItems) {
			selectedCartIds.add(item.getId());

			Product product = productService.getProductById(item.getProductId());
			item.setProduct(product);
		}

		session.setAttribute("selectedCartIds", selectedCartIds);

		model.addAttribute("customer", customer);
		model.addAttribute("cartItems", cartItems);

		return "buyNow";
	}

	@PostMapping("/place-order")
	public String placeOrder(@RequestParam(value = "selectedCartIds", required = false) List<Integer> selectedCartIds,
			@RequestParam("name") String name, @RequestParam("mobile") String mobile,
			@RequestParam(value = "deliveryEmail", required = false) String deliveryEmail,
			@RequestParam("addressChoice") String addressChoice,
			@RequestParam(value = "newAddress", required = false) String newAddress,
			@RequestParam("paymentMethod") String paymentMethod, HttpSession session) {

		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		if (selectedCartIds == null || selectedCartIds.isEmpty()) {
			return "redirect:/myCart";
		}

		Customer customer = customerService.getCustomerById(customerId);

		if (customer == null) {
			session.invalidate();
			return "redirect:/login";
		}

		String address;

		if ("permanent".equals(addressChoice)) {
			address = customer.getAddress();
		} else if ("recent".equals(addressChoice)) {
			address = orderService.getRecentAddress(customerId);
		} else if ("new".equals(addressChoice)) {
			address = newAddress;
		} else {
			return "redirect:/myCart";
		}

		if (address == null || address.isBlank()) {
			return "redirect:/buy-now";
		}

		String recipientEmail = deliveryEmail;
		if (recipientEmail == null || recipientEmail.isBlank()) {
			recipientEmail = customer.getEmail();
		}

		List<Cart> selectedItems = orderService.getSelectedCartItems(customerId, selectedCartIds);

		double orderTotal = 0;
		for (Cart cart : selectedItems) {
			orderTotal += cart.getProduct().getPrice() * cart.getQuantity();
		}

		orderService.placeOrder(customerId, name.trim(), mobile.trim(), address.trim(), paymentMethod, selectedCartIds);

		if (recipientEmail != null && !recipientEmail.isBlank()) {
			try {
				emailService.sendOrderConfirmation(recipientEmail, name.trim(), orderTotal);
			} catch (Exception emailError) {
				System.err.println("Order placed, but confirmation email failed: " + emailError.getMessage());
			}
		}

		session.removeAttribute("selectedCartIds");
		return "redirect:/my-orders";
	}

	// View My Orders
	@GetMapping("/my-orders")
	public String myOrders(HttpSession session, Model model) {

		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		List<Orders> orders = orderService.getMyOrders(customerId);

		model.addAttribute("orders", orders);

		return "myOrder";
	}

	// Cancel Order
	@PostMapping("/cancel-order")
	public String cancelOrder(int orderId, HttpSession session) {

		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		orderService.cancelOrder(orderId, customerId);

		return "redirect:/my-orders";
	}

	@PostMapping("/buy-now")
	public String buySelectedProducts(
			@RequestParam(value = "selectedCartIds", required = false) List<Integer> selectedCartIds,
			HttpSession session, Model model) {

		Integer customerId = (Integer) session.getAttribute("loginId");

		if (customerId == null) {
			return "redirect:/login";
		}

		if (selectedCartIds == null || selectedCartIds.isEmpty()) {
			return "redirect:/myCart";
		}

		List<Cart> selectedItems = orderService.getSelectedCartItems(customerId, selectedCartIds);

		if (selectedItems.isEmpty()) {
			return "redirect:/myCart";
		}

		List<Integer> validIds = selectedItems.stream().map(Cart::getId).toList();

		session.setAttribute("selectedCartIds", validIds);

		Customer customer = customerService.getCustomerById(customerId);
		for (Cart cart : selectedItems) {
			cart.setProduct(productService.getProductById(cart.getProductId()));
		}

		model.addAttribute("customer", customer);
		model.addAttribute("cartItems", selectedItems);

		return "buyNow";
	}

}
