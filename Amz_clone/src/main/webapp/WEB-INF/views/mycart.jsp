<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Cart | AMZ</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .cart-select-product {
            display: flex;
            align-items: center;
            gap: 8px;
            white-space: nowrap;
        }

        .cart-select-product input {
            width: 19px;
            height: 19px;
            accent-color: #008b95;
            cursor: pointer;
        }

        .cart-select-product label {
            color: #687786;
            cursor: pointer;
            font-size: 14px;
        }

        .checkout-btn:disabled {
            cursor: not-allowed;
            opacity: 0.55;
            transform: none;
        }
    </style>
</head>

<body class="cart-page">

<header class="cart-navbar">
    <a href="${pageContext.request.contextPath}/home" class="cart-logo">
        amz<span>.</span>
    </a>

    <nav class="cart-nav-links" aria-label="Account navigation">
        <a href="${pageContext.request.contextPath}/allProducts">Continue shopping</a>
        <a href="${pageContext.request.contextPath}/profile">Profile</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
</header>

<main class="cart-main">

    <section class="cart-banner">
        <div>
            <p class="cart-eyebrow">YOUR SHOPPING BAG</p>
            <h1>My Cart</h1>
            <p>Select the items you want to order.</p>
        </div>
        <div class="cart-banner-icon" aria-hidden="true">▱</div>
    </section>

    <c:choose>
        <c:when test="${empty cartItems}">
            <section class="empty-cart">
                <div class="empty-cart-icon" aria-hidden="true">▱</div>
                <p class="cart-eyebrow">YOUR NEXT GOOD FIND IS OUT THERE</p>
                <h2>Your cart is empty</h2>
                <p>Browse the collection and add something you love.</p>

                <a href="${pageContext.request.contextPath}/allProducts"
                   class="continue-btn">
                    Explore products <span>→</span>
                </a>
            </section>
        </c:when>

        <c:otherwise>
            <c:set var="totalCartQuantity" value="0" />

            <c:forEach var="item" items="${cartItems}">
                <c:set var="totalCartQuantity"
                       value="${totalCartQuantity + item.quantity}" />
            </c:forEach>

            <div class="cart-layout">
                <section class="cart-products">
                    <div class="cart-section-heading">
                        <div>
                            <p class="cart-eyebrow">READY WHEN YOU ARE</p>
                            <h2>Your items</h2>
                        </div>

                        <span class="cart-item-count">
                            ${totalCartQuantity} items in cart
                        </span>
                    </div>

                    <c:forEach var="item" items="${cartItems}">
                        <article class="cart-product-card js-cart-item"
                                 data-price="${item.product.price}"
                                 data-quantity="${item.quantity}">

                            <div class="cart-select-product">
								<input type="checkbox"
								class="js-cart-checkbox"
								id="select-${item.id}"
								name="selectedCartIds"
								value="${item.id}"
								form="checkoutForm"
								<c:if test="${empty selectedCartIds or selectedCartIds.contains(item.id)}">
								    checked
								</c:if>>
                                <label for="select-${item.id}">Select</label>
                            </div>

                            <a class="cart-product-image"
                               href="${pageContext.request.contextPath}/allProducts">
                                <%-- If imagepath already contains "images/", remove /images/ from this URL. --%>
                                <img src="${pageContext.request.contextPath}/images/${item.product.imagepath}"
                                     alt="${item.product.productName}"
                                     loading="lazy">
                            </a>

                            <div class="cart-product-details">
                                <span class="cart-category">
                                    ${item.product.category}
                                </span>

                                <h3>${item.product.productName}</h3>

                                <p class="cart-unit-price">
                                    Unit price:
                                    <strong>
                                        ₹<fmt:formatNumber
                                            value="${item.product.price}"
                                            minFractionDigits="2"
                                            maxFractionDigits="2"/>
                                    </strong>
                                </p>

                                <div class="cart-card-actions">
                                    <form action="${pageContext.request.contextPath}/update-cart-quantity"
                                          method="post"
                                          class="quantity-form">
                                        <input type="hidden"
                                               name="cartId"
                                               value="${item.id}">

                                        <label for="quantity-${item.id}">Qty</label>

                                        <select name="quantity"
                                                id="quantity-${item.id}"
                                                onchange="this.form.submit()">
                                            <c:forEach var="q" begin="1" end="10">
                                                <option value="${q}"
                                                    <c:if test="${q == item.quantity}">selected</c:if>>
                                                    ${q}
                                                </option>
                                            </c:forEach>
                                        </select>
										
										<c:forEach var="selectedId" items="${selectedCartIds}">
										    <input type="hidden" name="selectedCartIds" value="${selectedId}">
										</c:forEach>
                                    </form>

                                    <form action="${pageContext.request.contextPath}/remove-from-cart"
                                          method="post">
                                        <input type="hidden"
                                               name="cartId"
                                               value="${item.id}">
                                        <button type="submit" class="remove-btn">
                                            Remove
                                        </button>
                                    </form>
                                </div>
                            </div>

                            <div class="cart-line-total">
                                <span>Item total</span>
                                <strong>
                                    ₹<fmt:formatNumber
                                        value="${item.product.price * item.quantity}"
                                        minFractionDigits="2"
                                        maxFractionDigits="2"/>
                                </strong>
                            </div>
                        </article>
                    </c:forEach>

                    <a href="${pageContext.request.contextPath}/allProducts"
                       class="back-shopping">
                        ← Continue shopping
                    </a>
                </section>

                <aside class="order-summary">
                    <p class="cart-eyebrow">YOUR ORDER</p>
                    <h2>Order summary</h2>

                    <p class="summary-select-hint">
                        Total updates when you select or unselect an item.
                    </p>

                    <div class="summary-row">
                        <span>Selected quantity</span>
                        <strong id="selectedQuantity">0</strong>
                    </div>

                    <div class="summary-row">
                        <span>Selected subtotal</span>
                        <strong id="selectedSubtotal">₹0.00</strong>
                    </div>

                    <div class="summary-row">
                        <span>Delivery</span>
                        <strong class="free-delivery">FREE</strong>
                    </div>

                    <div class="summary-divider"></div>

                    <div class="summary-total">
                        <span>Selected total</span>
                        <strong id="selectedTotal">₹0.00</strong>
                    </div>

                    <form action="${pageContext.request.contextPath}/buy-now"
                          method="post"
                          id="checkoutForm">
                        <button type="submit"
                                class="checkout-btn"
                                id="checkoutButton">
                            Buy selected items <span>→</span>
                        </button>
                    </form>

                    <p class="secure-message">
                        <span aria-hidden="true">◇</span>
                        Secure checkout
                    </p>
                </aside>
            </div>
        </c:otherwise>
    </c:choose>
</main>

<footer class="cart-footer">
    <a href="${pageContext.request.contextPath}/home" class="cart-logo">
        amz<span>.</span>
    </a>
    <p>Useful finds for your everyday.</p>
    <small>© 2026 AMZ Shopping</small>
</footer>

<script>
    (function () {
        const checkboxes = document.querySelectorAll(".js-cart-checkbox");
        const quantityOutput = document.getElementById("selectedQuantity");
        const subtotalOutput = document.getElementById("selectedSubtotal");
        const totalOutput = document.getElementById("selectedTotal");
        const checkoutButton = document.getElementById("checkoutButton");

        function updateSelectedTotal() {
            let selectedQuantity = 0;
            let selectedTotal = 0;

            checkboxes.forEach(function (checkbox) {
                if (!checkbox.checked) {
                    return;
                }

                const itemCard = checkbox.closest(".js-cart-item");
                const price = Number(itemCard.dataset.price);
                const quantity = Number(itemCard.dataset.quantity);

                selectedQuantity += quantity;
                selectedTotal += price * quantity;
            });

            const formattedTotal = "₹" + selectedTotal.toFixed(2);

            quantityOutput.textContent = selectedQuantity;
            subtotalOutput.textContent = formattedTotal;
            totalOutput.textContent = formattedTotal;
            checkoutButton.disabled = selectedQuantity === 0;
        }

        checkboxes.forEach(function (checkbox) {
            checkbox.addEventListener("change", updateSelectedTotal);
        });

        updateSelectedTotal();
    })();
</script>

</body>
</html>