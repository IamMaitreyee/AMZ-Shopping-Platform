<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Checkout | AMZ</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="checkout-page">

<header class="checkout-navbar">
    <a class="checkout-logo" href="${pageContext.request.contextPath}/home">
        amz<span>.</span>
    </a>

    <nav>
        <a href="${pageContext.request.contextPath}/myCart">← Back to cart</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
</header>

<main class="checkout-main">

    <section class="checkout-hero">
        <p class="checkout-eyebrow">ALMOST YOURS</p>
        <h1>Delivery &amp; payment</h1>
        <p>Confirm who will receive this order and where it should be delivered.</p>
    </section>

    <c:set var="orderTotal" value="0" />
    <c:set var="totalQuantity" value="0" />

    <c:forEach var="item" items="${cartItems}">
        <c:set var="orderTotal"
               value="${orderTotal + (item.product.price * item.quantity)}" />
        <c:set var="totalQuantity"
               value="${totalQuantity + item.quantity}" />
    </c:forEach>

    <div class="checkout-layout">

        <div class="checkout-left">

            <section class="checkout-card">
                <div class="checkout-card-heading">
                    <span class="checkout-step">01</span>
                    <div>
                        <h2>Items in your order</h2>
                        <p>${totalQuantity} items selected</p>
                    </div>
                </div>

                <div class="checkout-items">
                    <c:forEach var="item" items="${cartItems}">
                        <article class="checkout-item">

                            <div class="checkout-item-image">
                                <%-- Cart contains Product; Product image field is imagepath. --%>
                                <img src="${pageContext.request.contextPath}/images/${item.product.imagepath}"
                                     alt="${item.product.productName}"
                                     loading="lazy">
                            </div>

                            <div class="checkout-item-info">
                                <span class="checkout-category">
                                    <c:out value="${item.product.category}"/>
                                </span>
                                <h3><c:out value="${item.product.productName}"/></h3>
                                <p>Quantity: ${item.quantity}</p>
                            </div>

                            <strong class="checkout-item-price">
                                ₹<fmt:formatNumber
                                    value="${item.product.price * item.quantity}"
                                    minFractionDigits="2"
                                    maxFractionDigits="2"/>
                            </strong>

                        </article>
                    </c:forEach>
                </div>
            </section>

            <form action="${pageContext.request.contextPath}/place-order"
                  method="post"
                  class="checkout-form"
                  id="placeOrderForm">

                <%-- Send the selected Cart row IDs, not Product IDs. --%>
                <c:forEach var="cartItem" items="${cartItems}">
                    <input type="hidden"
                           name="selectedCartIds"
                           value="${cartItem.id}">
                </c:forEach>

                <section class="checkout-card">
                    <div class="checkout-card-heading">
                        <span class="checkout-step">02</span>
                        <div>
                            <h2>Receiver details</h2>
                            <p>The receiver can be different from the account holder.</p>
                        </div>
                    </div>

                    <div class="checkout-fields">
                        <div class="checkout-field">
                            <label for="name">Receiver full name</label>
                            <input id="name"
                                   name="name"
                                   type="text"
                                   value="${customer.name}"
                                   autocomplete="name"
                                   required>
                        </div>

                        <div class="checkout-field">
                            <label for="mobile">Receiver mobile number</label>
                            <input id="mobile"
                                   name="mobile"
                                   type="tel"
                                   value="${customer.mobile}"
                                   pattern="[0-9]{10}"
                                   maxlength="10"
                                   autocomplete="tel"
                                   required>
                        </div>

                        <div class="checkout-field checkout-field-full">
                            <label for="deliveryEmail">Receiver email address</label>
                            <input id="deliveryEmail"
                                   name="deliveryEmail"
                                   type="email"
                                   value="${customer.email}"
                                   placeholder="receiver@example.com"
                                   autocomplete="email">
                        </div>
                    </div>
                </section>

                <section class="checkout-card">
                    <div class="checkout-card-heading">
                        <span class="checkout-step">03</span>
                        <div>
                            <h2>Delivery address</h2>
                            <p>Choose a saved address or enter a new one.</p>
                        </div>
                    </div>

                    <div class="address-options">

                        <label class="address-option">
                            <input type="radio"
                                   name="addressChoice"
                                   value="permanent"
                                   required>
                            <span class="address-option-mark"></span>
                            <span class="address-option-content">
                                <strong>Registration address</strong>
                                <span><c:out value="${customer.address}"/></span>
                            </span>
                        </label>

                        <c:if test="${not empty recentAddress}">
                            <label class="address-option">
                                <input type="radio"
                                       name="addressChoice"
                                       value="recent">
                                <span class="address-option-mark"></span>
                                <span class="address-option-content">
                                    <strong>Recent delivery address</strong>
                                    <span><c:out value="${recentAddress}"/></span>
                                </span>
                            </label>
                        </c:if>

                        <label class="address-option address-new-option">
                            <input type="radio"
                                   name="addressChoice"
                                   value="new">
                            <span class="address-option-mark"></span>
                            <span class="address-option-content">
                                <strong>Use a new address</strong>
                                <span>Enter the full address below.</span>
                            </span>
                        </label>

                    </div>

                    <div class="checkout-field checkout-field-full new-address-field">
                        <label for="newAddress">New delivery address</label>
                        <textarea id="newAddress"
                                  name="newAddress"
                                  rows="4"
                                  placeholder="House / flat, street, area, city, state, PIN code"></textarea>
                        <small>Select “Use a new address” when entering a new one.</small>
                    </div>
                </section>

                <section class="checkout-card">
                    <div class="checkout-card-heading">
                        <span class="checkout-step">04</span>
                        <div>
                            <h2>Payment method</h2>
                            <p>Choose how you would like to pay.</p>
                        </div>
                    </div>

                    <label class="payment-option">
                        <input type="radio"
                               name="paymentMethod"
                               value="Cash on Delivery"
                               checked>
                        <span class="payment-icon" aria-hidden="true">₹</span>
                        <span>
                            <strong>Cash on Delivery</strong>
                            <small>Pay when your order arrives.</small>
                        </span>
                    </label>
                </section>

                <aside class="checkout-summary checkout-summary-mobile">
                    <p class="checkout-eyebrow">ORDER SUMMARY</p>

                    <div class="checkout-summary-row">
                        <span>Items (${totalQuantity})</span>
                        <strong>
                            ₹<fmt:formatNumber value="${orderTotal}"
                                               minFractionDigits="2"
                                               maxFractionDigits="2"/>
                        </strong>
                    </div>

                    <div class="checkout-summary-row">
                        <span>Delivery</span>
                        <strong class="checkout-free">FREE</strong>
                    </div>

                    <div class="checkout-summary-divider"></div>

                    <div class="checkout-summary-total">
                        <span>Total payable</span>
                        <strong>
                            ₹<fmt:formatNumber value="${orderTotal}"
                                               minFractionDigits="2"
                                               maxFractionDigits="2"/>
                        </strong>
                    </div>

                    <button type="submit" class="place-order-button">
                        Place order <span>→</span>
                    </button>

                    <p class="checkout-secure">◇ Secure checkout</p>
                </aside>

            </form>
        </div>

        <aside class="checkout-summary checkout-summary-desktop">
            <p class="checkout-eyebrow">ORDER SUMMARY</p>
            <h2>One last look</h2>

            <div class="checkout-summary-row">
                <span>Items (${totalQuantity})</span>
                <strong>
                    ₹<fmt:formatNumber value="${orderTotal}"
                                       minFractionDigits="2"
                                       maxFractionDigits="2"/>
                </strong>
            </div>

            <div class="checkout-summary-row">
                <span>Delivery</span>
                <strong class="checkout-free">FREE</strong>
            </div>

            <div class="checkout-summary-divider"></div>

            <div class="checkout-summary-total">
                <span>Total payable</span>
                <strong>
                    ₹<fmt:formatNumber value="${orderTotal}"
                                       minFractionDigits="2"
                                       maxFractionDigits="2"/>
                </strong>
            </div>

            <button type="submit"
                    form="placeOrderForm"
                    class="place-order-button">
                Place order <span>→</span>
            </button>

            <p class="checkout-secure">◇ Secure checkout</p>
            <p class="checkout-note">
                Your order details will be saved with this purchase.
            </p>
        </aside>

    </div>
</main>

<footer class="checkout-footer">
    <a class="checkout-logo" href="${pageContext.request.contextPath}/home">
        amz<span>.</span>
    </a>
    <p>Useful finds for your everyday.</p>
    <small>© 2026 AMZ Shopping</small>
</footer>

</body>
</html>