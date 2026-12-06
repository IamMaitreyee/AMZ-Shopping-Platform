<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Profile | AMZ</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="amz-profile-page">

<header class="profile-navbar">
    <a class="profile-logo" href="${pageContext.request.contextPath}/home">
        amz<span>.</span>
    </a>

    <nav class="profile-nav-links" aria-label="Account navigation">
        <a href="${pageContext.request.contextPath}/home">Store</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
</header>

<main class="profile-main">

    <section class="profile-banner">
        <div class="profile-banner-copy">
            <p class="profile-eyebrow">YOUR AMZ ACCOUNT</p>
            <h1>Hello, <c:out value="${customer.name}"/>!</h1>
            <p>Your account details and shopping shortcuts, all in one place.</p>
        </div>
        <div class="profile-banner-art" aria-hidden="true">
            <span class="profile-banner-spark">✳</span>
            <span class="profile-banner-heart">♡</span>
        </div>
    </section>

    <section class="profile-shortcuts" aria-label="Shopping shortcuts">
        <a href="${pageContext.request.contextPath}/myCart" class="profile-shortcut">
            <span class="shortcut-icon shortcut-cart" aria-hidden="true">▱</span>
            <span class="shortcut-copy">
                <strong>My Cart</strong>
                <small>Pick up where you left off</small>
            </span>
            <span class="shortcut-arrow" aria-hidden="true">→</span>
        </a>

        <a href="${pageContext.request.contextPath}/my-wishlist" class="profile-shortcut">
            <span class="shortcut-icon shortcut-wishlist" aria-hidden="true">♡</span>
            <span class="shortcut-copy">
                <strong>Wishlist</strong>
                <small>Your saved favourites</small>
            </span>
            <span class="shortcut-arrow" aria-hidden="true">→</span>
        </a>

        <a href="${pageContext.request.contextPath}/my-orders" class="profile-shortcut">
            <span class="shortcut-icon shortcut-orders" aria-hidden="true">▣</span>
            <span class="shortcut-copy">
                <strong>My Orders</strong>
                <small>Track your purchases</small>
            </span>
            <span class="shortcut-arrow" aria-hidden="true">→</span>
        </a>
    </section>

    <section class="profile-details-card">
        <div class="profile-details-heading">
            <div class="profile-avatar">
                <c:choose>
                    <c:when test="${not empty customer.name}">
                        <c:out value="${customer.name.substring(0, 1).toUpperCase()}"/>
                    </c:when>
                    <c:otherwise>A</c:otherwise>
                </c:choose>
            </div>

            <div>
                <p class="profile-eyebrow">ACCOUNT INFORMATION</p>
                <h2>Personal details</h2>
                <p>Keep your contact information up to date.</p>
            </div>
        </div>

        <div class="profile-details-grid">
            <div class="profile-detail">
                <span>Full name</span>
                <strong>
                    <c:choose>
                        <c:when test="${not empty customer.name}">
                            <c:out value="${customer.name}"/>
                        </c:when>
                        <c:otherwise>Not provided</c:otherwise>
                    </c:choose>
                </strong>
            </div>

            <div class="profile-detail">
                <span>Email address</span>
                <strong>
                    <c:choose>
                        <c:when test="${not empty customer.email}">
                            <c:out value="${customer.email}"/>
                        </c:when>
                        <c:otherwise>Not provided</c:otherwise>
                    </c:choose>
                </strong>
            </div>

            <div class="profile-detail">
                <span>Phone number</span>
                <strong>
                    <c:choose>
                        <c:when test="${not empty customer.mobile}">
                            <c:out value="${customer.mobile}"/>
                        </c:when>
                        <c:otherwise>Not provided</c:otherwise>
                    </c:choose>
                </strong>
            </div>

            <div class="profile-detail profile-address-detail">
                <span>Delivery address</span>
                <strong>
                    <c:choose>
                        <c:when test="${not empty customer.address}">
                            <c:out value="${customer.address}"/>
                        </c:when>
                        <c:otherwise>Not provided</c:otherwise>
                    </c:choose>
                </strong>
            </div>

        </div>

        <div class="profile-card-footer">
            <p>Your account information is private to your AMZ account.</p>
            <a href="${pageContext.request.contextPath}/edit-profile"
               class="profile-edit-button">
                <span aria-hidden="true">✎</span> Edit profile
            </a>
        </div>
    </section>

</main>

<footer class="profile-footer">
    <a class="profile-logo" href="${pageContext.request.contextPath}/home">
        amz<span>.</span>
    </a>
    <p>Useful finds for your everyday.</p>
    <small>© 2026 AMZ Shopping</small>
</footer>

</body>
</html>