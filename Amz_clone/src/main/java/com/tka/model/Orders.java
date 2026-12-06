package com.tka.model;

import java.util.List;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Transient;
import lombok.Data;

@Entity
@Data
public class Orders {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;
	private int customerId;
	private String customerName;
	private String mobile;
	private String address;
	private String paymentMethod;
	private double totalAmount;
	private String orderDate;
	private String status;
	
	@Transient
	private List<OrderItem> orderItems;
	
	
}
