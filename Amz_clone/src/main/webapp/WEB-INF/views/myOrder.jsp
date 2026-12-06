<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Orders | AMZ</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="my-orders-page">

<header class="my-orders-navbar">
    <a href="${pageContext.request.contextPath}/home" class="my-orders-logo">
        amz<span>.</span>
    </a>

    <nav class="my-orders-nav" aria-label="Account navigation">
        <a href="${pageContext.request.contextPath}/allProducts">Shop products</a>
        <a href="${pageContext.request.contextPath}/profile">Profile</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
</header>

<main class="my-orders-main">
    <section class="my-orders-banner">
        <div>
            <p class="my-orders-eyebrow">YOUR SHOPPING JOURNEY</p>
            <h1>My Orders</h1>
            <p>Track your purchases and see their latest status.</p>
        </div>
        <div class="my-orders-banner-icon" aria-hidden="true">▣</div>
    </section>

    <c:choose>
        <c:when test="${empty orders}">
            <section class="my-orders-empty">
                <div class="my-orders-empty-icon" aria-hidden="true">▣</div>
                <p class="my-orders-eyebrow">YOUR NEXT GOOD FIND IS OUT THERE</p>
                <h2>No orders yet</h2>
                <p>Your placed orders and delivery updates will appear here.</p>

                <a class="my-orders-shop-button"
                   href="${pageContext.request.contextPath}/allProducts">
                    Explore products <span>→</span>
                </a>
            </section>
        </c:when>

        <c:otherwise>
            <div class="my-orders-heading">
                <div>
                    <p class="my-orders-eyebrow">ORDER HISTORY</p>
                    <h2>Your purchases</h2>
                </div>
                <span class="my-orders-count">${orders.size()} orders</span>
            </div>

            <section class="my-orders-list">
                <c:forEach var="order" items="${orders}">
                    <article class="my-order-card">

                        <header class="my-order-header">
                            <div class="my-order-meta">
                                <div>
                                    <span class="my-order-label">ORDER DATE</span>
                                    <p><c:out value="${order.orderDate}"/></p>
                                </div>

                                <div>
                                    <span class="my-order-label">PAYMENT</span>
                                    <p><c:out value="${order.paymentMethod}"/></p>
                                </div>
                            </div>

                            <c:choose>
                                <c:when test="${order.status eq 'Delivered'}">
                                    <span class="my-order-status status-delivered">Delivered</span>
                                </c:when>
                                <c:when test="${order.status eq 'Shipped'}">
                                    <span class="my-order-status status-shipped">Shipped</span>
                                </c:when>
                                <c:when test="${order.status eq 'Cancelled'}">
                                    <span class="my-order-status status-cancelled">Cancelled</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="my-order-status status-placed">
                                        <c:out value="${order.status}"/>
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </header>

                        <div class="my-order-delivery">
                            <strong>Delivering to</strong>
                            <span><c:out value="${order.customerName}"/></span>
                            <span><c:out value="${order.mobile}"/></span>
                            <span><c:out value="${order.address}"/></span>
                        </div>

                        <div class="my-order-items">
                            <c:forEach var="item" items="${order.orderItems}">
                                <div class="my-order-item">
                                    <div class="my-order-item-image">
                                        <%-- OrderItem has imagepath directly; it has no product field. --%>
                                        <img src="${pageContext.request.contextPath}/images/${item.imagepath}"
                                             alt="${item.productName}"
                                             loading="lazy">
                                    </div>

                                    <div class="my-order-item-info">
                                        <span class="my-order-item-category">
                                            <c:out value="${item.category}"/>
                                        </span>

                                        <h3><c:out value="${item.productName}"/></h3>
                                        <p>Quantity: ${item.quantity}</p>
                                    </div>

                                    <strong class="my-order-item-subtotal">
                                        ₹<fmt:formatNumber value="${item.subtotal}"
                                                           minFractionDigits="2"
                                                           maxFractionDigits="2"/>
                                    </strong>
                                </div>
                            </c:forEach>
                        </div>

                        <footer class="my-order-footer">
                            <div>
                                <span class="my-order-label">ORDER TOTAL</span>
                                <strong class="my-order-total">
                                    ₹<fmt:formatNumber value="${order.totalAmount}"
                                                       minFractionDigits="2"
                                                       maxFractionDigits="2"/>
                                </strong>
                            </div>

                            <c:if test="${order.status eq 'Placed'}">
                                <form action="${pageContext.request.contextPath}/cancel-order"
                                      method="post">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <button type="submit" class="my-order-cancel-button">
                                        Cancel order
                                    </button>
                                </form>
                            </c:if>
                        </footer>

                    </article>
                </c:forEach>
            </section>
        </c:otherwise>
    </c:choose>
</main>

<footer class="my-orders-footer">
    <a href="${pageContext.request.contextPath}/home" class="my-orders-logo">
        amz<span>.</span>
    </a>
    <p>Useful finds for your everyday.</p>
    <small>© 2026 AMZ Shopping</small>
</footer>

</body>
</html>