<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create account | AMZ</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="register-page">

<main class="register-shell">
    <section class="register-card">
        <a class="register-brand" href="${pageContext.request.contextPath}/">
            amz<span>.</span>
        </a>

        <header class="register-heading">
            <p class="register-eyebrow">YOUR EVERYDAY SHOPPING DESTINATION</p>
            <h1>Create your account</h1>
            <p>Enter your details to get started with AMZ.</p>
        </header>

        <c:if test="${not empty msg}">
            <div class="register-message" role="status">${msg}</div>
        </c:if>

        <form class="register-form"
              action="${pageContext.request.contextPath}/register"
              method="post">

            <div class="register-field register-field-full">
                <label for="name">Full name</label>
                <input id="name" name="name" type="text"
                       placeholder="Enter your full name"
                       autocomplete="name" required>
            </div>

            <div class="register-field">
                <label for="email">Email address</label>
                <input id="email" name="email" type="email"
                       placeholder="you@example.com"
                       autocomplete="email" required>
            </div>

            <div class="register-field">
                <label for="mobile">Mobile number</label>
                <input id="mobile" name="mobile" type="tel"
                       placeholder="10-digit mobile number"
                       pattern="[0-9]{10}" maxlength="10"
                       autocomplete="tel" required>
                <small>Enter 10 digits without spaces.</small>
            </div>

            <div class="register-field register-field-full">
                <label for="address">Delivery address</label>
                <textarea id="address" name="address" rows="3"
                          placeholder="House / street, area, city, PIN code"
                          autocomplete="street-address" required></textarea>
            </div>

            <div class="register-field">
                <label for="username">Username</label>
                <input id="username" name="username" type="text"
                       placeholder="Choose a username"
                       autocomplete="username" required>
            </div>

            <div class="register-field">
                <label for="password">Password</label>
                <input id="password" name="password" type="password"
                       placeholder="Create a password"
                       minlength="6" autocomplete="new-password" required>
                <small>Use at least 6 characters.</small>
            </div>

            <button class="register-submit" type="submit">
                Create account <span aria-hidden="true">→</span>
            </button>

            <p class="register-login">
                Already have an account?
                <a href="${pageContext.request.contextPath}/login">Log in</a>
            </p>
        </form>
    </section>
</main>

</body>
</html>