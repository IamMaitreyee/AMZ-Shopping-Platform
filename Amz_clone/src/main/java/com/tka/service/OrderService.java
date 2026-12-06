
package com.tka.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.model.Cart;
import com.tka.model.OrderItem;
import com.tka.model.Orders;
import com.tka.model.Product;
import com.tka.repo.CartRepo;
import com.tka.repo.OrderItemRepo;
import com.tka.repo.OrderRepo;

import jakarta.transaction.Transactional;

@Service
public class OrderService {

    @Autowired
    OrderRepo orderRepo;

    @Autowired
    OrderItemRepo orderItemRepo;

    @Autowired
    CartRepo cartRepo;

    @Autowired
    ProductService productService;

    @Autowired
    CartService cartService;


    // Place Order for Selected Products
    @Transactional
    public void placeOrder(
            Integer customerId,
            String name,
            String mobile,
            String address,
            String paymentMethod,
            List<Integer> selectedCartIds) {

        // Get only selected products belonging to this customer
        List<Cart> cartItems =
                getSelectedCartItems(customerId, selectedCartIds);

        if (cartItems.isEmpty()) {
            throw new RuntimeException("No products selected");
        }

        // Validate Customer Details
        if (name == null || name.trim().isEmpty()
                || mobile == null || mobile.trim().isEmpty()
                || address == null || address.trim().isEmpty()) {

            throw new RuntimeException("Please enter all customer details");
        }

        // Only COD Payment Allowed
        if (!"Cash on Delivery".equals(paymentMethod)) {
            throw new RuntimeException("Invalid payment method");
        }

        double totalAmount = 0;

        // Calculate Selected Products Total
        for (Cart cart : cartItems) {

            Product product = cart.getProduct();

            totalAmount += product.getPrice() * cart.getQuantity();
        }

        // Create Order
        Orders order = new Orders();

        order.setCustomerId(customerId);
        order.setCustomerName(name);
        order.setMobile(mobile);
        order.setAddress(address);
        order.setPaymentMethod(paymentMethod);
        order.setTotalAmount(totalAmount);
        order.setOrderDate(java.time.LocalDateTime.now().toString());
        order.setStatus("Placed");

        // Save Order
        Orders savedOrder = orderRepo.save(order);

        // Create Order Items
        List<OrderItem> orderItems = new ArrayList<>();

        for (Cart cart : cartItems) {

            Product product = cart.getProduct();

            OrderItem item = new OrderItem();

            item.setOrderId(savedOrder.getId());
            item.setProductId(product.getId());
            item.setProductName(product.getProductName());
            item.setCategory(product.getCategory());
            item.setImagepath(product.getImagepath());
            item.setPrice(product.getPrice());
            item.setQuantity(cart.getQuantity());
            item.setSubtotal(product.getPrice() * cart.getQuantity());

            orderItems.add(item);
        }

        // Save Selected Order Items
        orderItemRepo.saveAll(orderItems);

        // Delete Only Selected Cart Products
        cartRepo.deleteAll(cartItems);
    }


    // Get My Orders
    public List<Orders> getMyOrders(Integer customerId) {

        List<Orders> orders =
                orderRepo.findByCustomerIdOrderByIdDesc(customerId);

        for (Orders order : orders) {

            List<OrderItem> items =
                    orderItemRepo.findByOrderId(order.getId());

            order.setOrderItems(items);
        }

        return orders;
    }


    // Cancel Order
    public void cancelOrder(int orderId, Integer customerId) {

        Orders order = orderRepo.findById(orderId).orElse(null);

        if (order != null && order.getCustomerId() == customerId
                && "Placed".equals(order.getStatus())) {

            order.setStatus("Cancelled");

            orderRepo.save(order);
        }
    }

    // Get Selected Cart Products
    public List<Cart> getSelectedCartItems(
            Integer customerId,
            List<Integer> selectedCartIds) {

        List<Cart> selectedItems = new ArrayList<>();

        if (customerId == null || selectedCartIds == null || selectedCartIds.isEmpty()) {
            return selectedItems;
        }

        java.util.Set<Integer> idsStillToFind =
                new java.util.LinkedHashSet<>(selectedCartIds);

        List<Cart> customerCartItems = cartService.getCartItems(customerId);

        for (Cart cart : customerCartItems) {
            if (idsStillToFind.remove(cart.getId())) {
                Product product = productService.getProductById(cart.getProductId());

                if (product == null) {
                    throw new RuntimeException(
                            "Product not found for cart item " + cart.getId());
                }

                cart.setProduct(product);
                selectedItems.add(cart);
            }
        }

        if (!idsStillToFind.isEmpty()) {
            throw new RuntimeException(
                    "These selected cart IDs are not in this customer's cart: "
                            + idsStillToFind);
        }

        return selectedItems;
    }

    public String getRecentAddress(Integer customerId) {
        return orderRepo
                .findFirstByCustomerIdOrderByIdDesc(customerId)
                .map(Orders::getAddress)
                .orElse(null);
    }

}
