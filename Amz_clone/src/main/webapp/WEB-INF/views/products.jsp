<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>
        <c:choose>
            <c:when test="${not empty keyword}">Search results | AMZ</c:when>
            <c:otherwise>${category} | AMZ</c:otherwise>
        </c:choose>
    </title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="catalog-page">

<header class="catalog-header">
    <a class="catalog-logo" href="${pageContext.request.contextPath}/home">amz<span>.</span></a>

    <form class="catalog-search" action="${pageContext.request.contextPath}/search" method="get">
        <input type="search" name="keyword" value="${keyword}"
               placeholder="Search products" aria-label="Search products">
        <button type="submit" aria-label="Search">⌕</button>
    </form>

    <nav class="catalog-account" aria-label="Account">
        <a href="${pageContext.request.contextPath}/myCart">My Cart</a>
        <a href="${pageContext.request.contextPath}/profile">Profile</a>
    </nav>
</header>

<main class="catalog-main">
    <div class="catalog-breadcrumb">
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <span>›</span>
        <span><c:out value="${not empty keyword ? 'Search results' : category}"/></span>
    </div>

    <section class="catalog-heading">
        <div>
            <p class="catalog-eyebrow">
                <c:choose>
                    <c:when test="${not empty keyword}">YOUR SEARCH, YOUR NEXT GOOD FIND</c:when>
                    <c:otherwise>EXPLORE THE COLLECTION</c:otherwise>
                </c:choose>
            </p>

            <c:choose>
                <c:when test="${not empty keyword}">
                    <h1>Results for “<c:out value="${keyword}"/>”</h1>
                </c:when>
                <c:otherwise>
                    <h1><c:out value="${category}"/></h1>
                </c:otherwise>
            </c:choose>

            <p>Useful finds picked for your everyday.</p>
        </div>

        <a class="catalog-back" href="${pageContext.request.contextPath}/home">← Back to home</a>
    </section>

    <c:choose>
        <c:when test="${empty products}">
            <section class="catalog-empty">
                <span aria-hidden="true">⌕</span>
                <h2>No products found</h2>
                <p>
                    <c:choose>
                        <c:when test="${not empty keyword}">
                            We couldn’t find products matching “<c:out value="${keyword}"/>”.
                            Try another search.
                        </c:when>
                        <c:otherwise>
                            There are no products in this category right now.
                        </c:otherwise>
                    </c:choose>
                </p>
                <a href="${pageContext.request.contextPath}/allProducts">Explore all products</a>
            </section>
        </c:when>

        <c:otherwise>
            <p class="catalog-count"><c:out value="${products.size()}"/> products</p>

            <section class="catalog-grid" aria-label="Products">
                <c:forEach var="p" items="${products}">
                    <article class="catalog-product-card">
                        <a class="catalog-product-image"
                           href="${pageContext.request.contextPath}/allProducts">
                            <%-- If imagepath is just a filename, keep /images/ here.
                                 If it already contains "images/", use the alternate src below. --%>
                            <img src="${pageContext.request.contextPath}/images/${p.imagepath}"
                                 alt="<c:out value='${p.productName}'/>"
                                 loading="lazy"
                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/no-image.jpg';">
                        </a>

                        <div class="catalog-product-info">
                            <span class="catalog-product-category">
                                <c:out value="${p.category}"/>
                            </span>
                            <h2><c:out value="${p.productName}"/></h2>
                            <p class="catalog-product-price">₹<c:out value="${p.price}"/></p>

							<div class="product-actions">
							    <form action="${pageContext.request.contextPath}/add-to-cart" method="post">
							        <input type="hidden" name="productId" value="${p.id}">
							        <button type="submit" class="add-cart-btn">Add to cart</button>
							    </form>

							    <form action="${pageContext.request.contextPath}/add-to-wishlist" method="post">
							        <input type="hidden" name="productId" value="${p.id}">

							        <c:choose>
							            <c:when test="${wishlistProductIds.contains(p.id)}">
							                <button type="submit" class="wishlist-button saved"
							                        aria-label="Remove from wishlist">♥</button>
							            </c:when>
							            <c:otherwise>
							                <button type="submit" class="wishlist-button"
							                        aria-label="Add to wishlist">♡</button>
							            </c:otherwise>
							        </c:choose>
							    </form>
							</div>
                        </div>
                    </article>
                </c:forEach>
            </section>
        </c:otherwise>
    </c:choose>
</main>

</body>
</html>