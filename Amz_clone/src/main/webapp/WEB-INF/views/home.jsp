<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>AMZ | Everyday finds</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="amz-home">

<header class="amz-header">
    <a class="amz-logo" href="${pageContext.request.contextPath}/home">
        amz<span>.</span>
    </a>

    <form class="amz-search" action="${pageContext.request.contextPath}/allProducts" method="get">
        <input type="search" name="productName" placeholder="Search products"
               value="${param.productName}" aria-label="Search products">
        <button type="submit" aria-label="Search">⌕</button>
    </form>

    <nav class="amz-user-links" aria-label="Account">
        <a href="${pageContext.request.contextPath}/profile">Profile</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
</header>

<nav class="amz-category-nav" aria-label="Product categories">
    <a href="${pageContext.request.contextPath}/allProducts">All products</a>
    <a href="${pageContext.request.contextPath}/get-product-by-category/Electronics">Electronics</a>
    <a href="${pageContext.request.contextPath}/get-product-by-category/Fashion">Fashion</a>
    <a href="${pageContext.request.contextPath}/get-product-by-category/Home">Home &amp; Kitchen</a>
    <a href="${pageContext.request.contextPath}/get-product-by-category/Books">Books</a>
    <a href="${pageContext.request.contextPath}/get-product-by-category/Sports">Sports</a>
</nav>

<main>
    <section class="amz-hero">
        <div class="amz-hero-content">
            <p class="amz-eyebrow">A LITTLE SOMETHING FOR EVERY DAY</p>
            <h1>Good finds.<br>Great everyday value<span>.</span></h1>
            <p class="amz-hero-copy">
                Discover useful things for your home, work, and everything in between.
            </p>
            <a href="#featured-products" class="amz-shop-btn">Explore the collection <span>→</span></a>
        </div>

        <div class="amz-hero-art" aria-hidden="true">
            <div class="amz-hero-orbit"></div>
            <div class="amz-hero-disc">amz<span>.</span></div>
            <div class="amz-floating-card amz-floating-one">✦<small>GOOD FINDS</small></div>
            <div class="amz-floating-card amz-floating-two">♡<small>YOUR FAVOURITES</small></div>
            <div class="amz-art-note">Find your next<br>favourite thing.</div>
        </div>
    </section>

    <section class="amz-categories">
        <div class="amz-section-heading">
            <div>
                <p class="amz-eyebrow">BROWSE THE STORE</p>
                <h2>Shop by category</h2>
            </div>
            <a href="${pageContext.request.contextPath}/allProducts">View all products <span>→</span></a>
        </div>

        <div class="amz-category-grid">
            <a href="${pageContext.request.contextPath}/get-product-by-category/Electronics" class="amz-category-tile tile-tech">
                <span class="amz-category-icon">⌁</span><strong>Electronics</strong><small>Everyday tech and essentials</small>
            </a>
            <a href="${pageContext.request.contextPath}/get-product-by-category/Fashion" class="amz-category-tile tile-fashion">
                <span class="amz-category-icon">✳</span><strong>Fashion</strong><small>Find your everyday style</small>
            </a>
            <a href="${pageContext.request.contextPath}/get-product-by-category/Home" class="amz-category-tile tile-home">
                <span class="amz-category-icon">⌂</span><strong>Home &amp; Kitchen </strong><small>Small touches for your space</small>
            </a>
            <a href="${pageContext.request.contextPath}/get-product-by-category/Books" class="amz-category-tile tile-books">
                <span class="amz-category-icon">▤</span><strong>Books</strong><small>Something new to explore</small>
            </a>
            <a href="${pageContext.request.contextPath}/get-product-by-category/Sports" class="amz-category-tile tile-sports">
                <span class="amz-category-icon">⚽</span><strong>Sports</strong><small>Gear up and get moving</small>
            </a>
        </div>
    </section>

    <section class="amz-products" id="featured-products">
        <div class="amz-section-heading">
            <div>
                <p class="amz-eyebrow">A FEW GOOD FINDS</p>
                <h2>Popular products</h2>
                <p class="amz-section-copy">Explore items selected from our collection.</p>
            </div>
            <a href="${pageContext.request.contextPath}/allProducts">See the full collection <span>→</span></a>
        </div>

        <c:choose>
            <c:when test="${not empty products}">
                <div class="amz-product-grid">
                    <c:forEach var="product" items="${products}">
                        <article class="amz-product-card">
                            <a class="amz-product-image"
                               href="${pageContext.request.contextPath}/allProducts">
                                <%-- imagepath should contain a filename such as watch.jpg
                                     stored under src/main/resources/static/images/ --%>
                                <img src="${pageContext.request.contextPath}/images/${product.imagepath}"
                                     alt="${product.productName}" loading="lazy">
                            </a>

                            <div class="amz-product-info">
                                <span class="amz-product-category">${product.category}</span>
                                <h3>${product.productName}</h3>
                                <p class="amz-product-price">₹${product.price}</p>

                                <div class="amz-product-actions">
                                    <form action="${pageContext.request.contextPath}/add-to-cart" method="post">
                                        <input type="hidden" name="productId" value="${product.id}">
                                        <button type="submit">Add to cart</button>
                                    </form>
                                    <a href="${pageContext.request.contextPath}/allProducts"
                                       class="amz-product-more">View details</a>
                                </div>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>

            <c:otherwise>
                <div class="amz-empty-products">
                    <span>✦</span>
                    <h3>Products are on their way</h3>
                    <p>There are no products to show right now. Please check back soon.</p>
                    <a href="${pageContext.request.contextPath}/allProducts">Browse all products</a>
                </div>
            </c:otherwise>
        </c:choose>
    </section>
</main>

<footer class="amz-footer">
    <a class="amz-logo" href="${pageContext.request.contextPath}/home">amz<span>.</span></a>
    <p>Useful finds for your everyday.</p>
    <small>© 2026 AMZ Shopping</small>
</footer>

</body>
</html>