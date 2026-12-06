package com.tka.service;

import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    private final JavaMailSender mailSender;

    public EmailService(JavaMailSender mailSender) {
        this.mailSender = mailSender;
    }

    public void sendOrderConfirmation(
            String recipientEmail,
            String customerName,
            double orderTotal) {

        if (recipientEmail == null || recipientEmail.isBlank()) {
            throw new IllegalArgumentException("Customer email is missing");
        }

        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(recipientEmail);
        message.setSubject("AMZ order placed successfully");
        message.setText(
                "Hello " + customerName + ",\n\n"
                + "Your AMZ order has been placed successfully.\n"
                + "Order total: ₹" + String.format("%.2f", orderTotal) + "\n\n"
                + "You can check your order status from the My Orders page.\n\n"
                + "Thank you for shopping with AMZ."
        );

        mailSender.send(message);
    }
}