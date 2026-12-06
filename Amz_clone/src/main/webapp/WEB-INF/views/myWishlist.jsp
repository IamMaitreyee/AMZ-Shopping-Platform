<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Wishlist | AMZ</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="wishlist-page">

<header class="wishlist-navbar">
    <a href="${pageContext.request.contextPath}/home" class="wishlist-logo">
        amz<span>.</span>
    </a>

    <nav class="wishlist-nav-links" aria-label="Account navigation">
        <a href="${pageContext.request.contextPath}/allProducts">Shop products</a>
        <a href="${pageContext.request.contextPath}/profile">Profile</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
</header>

<main class="wishlist-main">

    <section class="wishlist-banner">
        <div>
            <p class="wishlist-eyebrow">YOUR PERSONAL COLLECTION</p>
            <h1>My Wishlist <span>♡</span></h1>
            <p>Your favourite finds, saved in one place.</p>
        </div>
        <div class="wishlist-banner-icon" aria-hidden="true">♡</div>
    </section>

    <div class="wishlist-heading">
        <div>
            <p class="wishlist-eyebrow">SAVED FOR LATER</p>
            <h2>Saved products</h2>
            <p>Ready when you are.</p>
        </div>

        <span class="wishlist-count">
            <c:out value="${wishlistItems.size()}"/> items
        </span>
    </div>

    <c:choose>
        <c:when test="${empty wishlistItems}">
            <section class="wishlist-empty">
                <div class="wishlist-empty-icon" aria-hidden="true">♡</div>
                <p class="wishlist-eyebrow">MAKE ROOM FOR A GOOD FIND</p>
                <h2>Your wishlist is empty</h2>
                <p>Save products you like and they’ll be waiting here for you.</p>
                <a href="${pageContext.request.contextPath}/allProducts"
                   class="wishlist-shop-btn">
                    Explore products <span>→</span>
                </a>
            </section>
        </c:when>

        <c:otherwise>
            <section class="wishlist-grid" aria-label="Saved products">
                <c:forEach var="item" items="${wishlistItems}">
                    <article class="wishlist-card">
                        <div class="wishlist-image">
                            <%-- Product property is imagepath with lowercase p. --%>
                            <img src="${pageContext.request.contextPath}/images/${item.product.imagepath}"
                                 alt="${item.product.productName}"
                                 loading="lazy">
                            <span class="wishlist-saved-badge" aria-label="Saved">♥</span>
                        </div>

                        <div class="wishlist-card-details">
                            <span class="wishlist-category">
                                <c:out value="${item.product.category}"/>
                            </span>

                            <h3><c:out value="${item.product.productName}"/></h3>

                            <p class="wishlist-price">
                                ₹<fmt:formatNumber value="${item.product.price}"
                                                   minFractionDigits="2"
                                                   maxFractionDigits="2"/>
                            </p>

                            <div class="wishlist-actions">
                                <form action="${pageContext.request.contextPath}/add-to-cart"
                                      method="post">
                                    <input type="hidden"
                                           name="productId"
                                           value="${item.productId}">
                                    <button type="submit" class="wishlist-add-btn">
                                        Add to cart
                                    </button>
                                </form>

                                <form action="${pageContext.request.contextPath}/remove-from-wishlist"
                                      method="post">
                                    <input type="hidden"
                                           name="wishlistId"
                                           value="${item.id}">
                                    <button type="submit"
                                            class="wishlist-remove-btn"
                                            aria-label="Remove ${item.product.productName} from wishlist"
                                            title="Remove from wishlist">
                                        Remove
                                    </button>
                                </form>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </section>
        </c:otherwise>
    </c:choose>

</main>

<footer class="wishlist-footer">
    <a href="${pageContext.request.contextPath}/home" class="wishlist-logo">
        amz<span>.</span>
    </a>
    <p>Useful finds for your everyday.</p>
    <small>© 2026 AMZ Shopping</small>
</footer>

</body>
</html>