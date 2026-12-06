<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Edit Profile | AMZ</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="edit-profile-page">

<header class="edit-navbar">
    <a href="${pageContext.request.contextPath}/home" class="edit-logo">
        amz<span>.</span>
    </a>

    <nav class="edit-nav-links" aria-label="Account navigation">
        <a href="${pageContext.request.contextPath}/profile">← Back to profile</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
</header>

<main class="edit-profile-main">

    <section class="edit-banner">
        <div>
            <p class="edit-eyebrow">YOUR AMZ ACCOUNT</p>
            <h1>Edit your profile</h1>
            <p>Update your account information and password securely.</p>
        </div>
        <div class="edit-banner-icon" aria-hidden="true">✎</div>
    </section>

    <c:if test="${not empty msg}">
        <div class="edit-message" role="status">
            <c:out value="${msg}"/>
        </div>
    </c:if>

    <section class="edit-form-card">
        <div class="edit-section-heading">
            <span class="edit-step">01</span>
            <div>
                <h2>Personal information</h2>
                <p>Keep the contact details on your account up to date.</p>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/update-profile"
              method="post">

            <div class="edit-fields-grid">
                <div class="edit-field">
                    <label for="name">Full name</label>
                    <input id="name" type="text" name="name"
                           value="${customer.name}"
                           placeholder="Enter your full name"
                           autocomplete="name" required>
                </div>

                <div class="edit-field">
                    <label for="email">Email address</label>
                    <input id="email" type="email" name="email"
                           value="${customer.email}"
                           placeholder="you@example.com"
                           autocomplete="email" required>
                </div>

                <div class="edit-field">
                    <label for="mobile">Mobile number</label>
                    <input id="mobile" type="tel" name="mobile"
                           value="${customer.mobile}"
                           placeholder="10-digit mobile number"
                           pattern="[0-9]{10}" maxlength="10"
                           autocomplete="tel" required>
                    <small>Enter 10 digits without spaces.</small>
                </div>

                <div class="edit-field">
                    <label for="username">Username</label>
                    <input id="username" type="text" name="username"
                           value="${customer.username}" readonly>
                    <small>Username cannot be changed here.</small>
                </div>

                <div class="edit-field edit-field-full">
                    <label for="address">Delivery address</label>
                    <textarea id="address" name="address" rows="4"
                              placeholder="House / flat, street, area, city, state, PIN code"
                              autocomplete="street-address" required><c:out value="${customer.address}"/></textarea>
                </div>
            </div>

            <div class="edit-form-buttons">
                <a href="${pageContext.request.contextPath}/profile"
                   class="edit-cancel-button">Cancel</a>
                <button type="submit" class="edit-save-button">
                    Save profile changes <span>→</span>
                </button>
            </div>
        </form>
    </section>

    <section class="change-password-card">
        <div class="edit-section-heading">
            <span class="edit-step password-step">02</span>
            <div>
                <h2>Change password</h2>
                <p>Enter your current password to authorize a new one.</p>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/update-password"
              method="post">

            <div class="edit-fields-grid password-fields">
                <div class="edit-field edit-field-full">
                    <label for="currentPassword">Current password</label>
                    <input id="currentPassword" type="password"
                           name="currentPassword"
                           placeholder="Enter your current password"
                           autocomplete="current-password" required>
                </div>

                <div class="edit-field">
                    <label for="newPassword">New password</label>
                    <input id="newPassword" type="password"
                           name="newPassword"
                           placeholder="At least 6 characters"
                           minlength="6"
                           autocomplete="new-password" required>
                </div>

                <div class="edit-field">
                    <label for="confirmPassword">Confirm new password</label>
                    <input id="confirmPassword" type="password"
                           name="confirmPassword"
                           placeholder="Enter the new password again"
                           minlength="6"
                           autocomplete="new-password" required>
                </div>
            </div>

            <p class="password-help">
                Your password changes only when the current password is correct
                and both new password fields match.
            </p>

            <div class="edit-form-buttons">
                <button type="submit" class="password-save-button">
                    Update password <span>→</span>
                </button>
            </div>
        </form>
    </section>

    <p class="edit-privacy-note">
        Your account information is used to support your AMZ shopping experience.
    </p>
</main>

<footer class="edit-footer">
    <a href="${pageContext.request.contextPath}/home" class="edit-logo">
        amz<span>.</span>
    </a>
    <p>Useful finds for your everyday.</p>
    <small>© 2026 AMZ Shopping</small>
</footer>

</body>
</html>