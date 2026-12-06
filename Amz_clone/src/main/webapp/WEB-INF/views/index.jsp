<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="theme-color" content="#111a22">
  <title>AMZ | Your everyday, better</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body class="index-page">
<header class="index-header">
  <nav class="index-navbar" aria-label="Main navigation">
    <a class="index-logo" href="${pageContext.request.contextPath}/" aria-label="AMZ home">amz<span>.</span></a>
    <div class="index-nav-links">
      <a href="${pageContext.request.contextPath}/login" class="login-link">Login</a>
      <a href="${pageContext.request.contextPath}/register-page" class="register-link">Register <span aria-hidden="true">→</span></a>
    </div>
  </nav>
</header>

<main>
  <section class="index-hero">
    <div class="index-hero-inner">
      <div class="index-hero-copy">
        <span class="index-hero-tag"><i></i> YOUR EVERYDAY SHOPPING DESTINATION</span>
        <h1>Good things<br>for <em>every day.</em></h1>
        <p>Discover useful finds for your home, your style and everything in between. A thoughtful collection, all in one place.</p>
        <div class="index-hero-actions">
          <a href="${pageContext.request.contextPath}/login" class="index-primary-button">Start shopping <span aria-hidden="true">→</span></a>
          <a href="#index-categories" class="index-text-button">Explore categories <span aria-hidden="true">↓</span></a>
        </div>
        <div class="index-social-proof"><div class="proof-avatars"><span>A</span><span>M</span><span>S</span></div><p><strong>A little something for everyone</strong><small>Browse the AMZ collection</small></p></div>
      </div>
      <div class="index-hero-visual" aria-label="A curated selection of everyday products">
        <div class="visual-backdrop"></div>
        <div class="visual-orbit orbit-one"></div><div class="visual-orbit orbit-two"></div>
        <div class="visual-product product-tile-one"><span>⌁</span><small>TECH</small></div>
        <div class="visual-product product-tile-two"><span>♧</span><small>STYLE</small></div>
        <div class="visual-product product-tile-three"><span>⌂</span><small>HOME</small></div>
        <div class="visual-product product-tile-four"><span>▤</span><small>READ</small></div>
        <div class="visual-center"><span>amz<span>.</span></span><small>FIND YOUR<br>EVERYDAY FAVOURITE</small></div>
        <div class="visual-note"><span>✦</span> Good finds live here</div>
      </div>
    </div>
    <div class="hero-bottom-line"><span>DISCOVER</span><span>YOUR NEXT GOOD FIND</span><span>AMZ SHOPPING</span></div>
  </section>

  <section class="index-categories" id="index-categories">
    <div class="index-section-heading"><div><span class="index-kicker">A WORLD OF GOOD FINDS</span><h2>What are you<br><em>looking for?</em></h2></div><p>From useful tech to little home upgrades, browse a collection made for your everyday.</p></div>
    <div class="index-category-grid">
      <a class="index-category-card index-electronics" href="${pageContext.request.contextPath}/login"><span class="index-category-number">01 / 05</span><span class="index-category-symbol" aria-hidden="true">⌁</span><div><h3>Electronics</h3><p>Smart picks for modern life</p></div><b aria-hidden="true">↗</b></a>
      <a class="index-category-card index-fashion" href="${pageContext.request.contextPath}/login"><span class="index-category-number">02 / 05</span><span class="index-category-symbol" aria-hidden="true">♧</span><div><h3>Fashion</h3><p>Find your own kind of style</p></div><b aria-hidden="true">↗</b></a>
      <a class="index-category-card index-home" href="${pageContext.request.contextPath}/login"><span class="index-category-number">03 / 05</span><span class="index-category-symbol" aria-hidden="true">⌂</span><div><h3>Home &amp; kitchen</h3><p>Small details, happier spaces</p></div><b aria-hidden="true">↗</b></a>
      <a class="index-category-card index-books" href="${pageContext.request.contextPath}/login"><span class="index-category-number">04 / 05</span><span class="index-category-symbol" aria-hidden="true">▤</span><div><h3>Books</h3><p>Turn the page to something new</p></div><b aria-hidden="true">↗</b></a>
      <a class="index-category-card index-sports" href="${pageContext.request.contextPath}/login"><span class="index-category-number">05 / 05</span><span class="index-category-symbol" aria-hidden="true">◎</span><div><h3>Sports &amp; outdoors</h3><p>Gear for wherever you’re going</p></div><b aria-hidden="true">↗</b></a>
    </div>
  </section>

  <section class="index-featured">
    <div class="index-featured-heading"><div><span class="index-kicker">A SNEAK PEEK</span><h2>Good finds, <em>just ahead.</em></h2></div><p>Sign in to explore products, save favourites and start building your cart.</p></div>
    <c:choose>
      <c:when test="${not empty products}">
        <div class="index-featured-grid">
          <c:forEach var="product" items="${products}" varStatus="loop">
            <c:if test="${loop.index lt 4}">
              <a class="index-featured-product" href="${pageContext.request.contextPath}/login">
                <div class="index-featured-image"><img src="${pageContext.request.contextPath}/images/${product.imagepath}" alt="${product.productName}" loading="lazy" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/no-image.jpg';"><span>${product.category}</span></div>
                <div class="index-featured-info"><h3>${product.productName}</h3><strong>₹${product.price}</strong></div>
              </a>
            </c:if>
          </c:forEach>
        </div>
      </c:when>
      <c:otherwise><div class="index-featured-placeholder"><span>✦</span><p>Our collection is getting ready.<br>Come on in and discover what’s new.</p><a href="${pageContext.request.contextPath}/login">Sign in to explore <b aria-hidden="true">→</b></a></div></c:otherwise>
    </c:choose>
  </section>

  <section class="index-cta"><div><span class="index-kicker">YOUR NEXT FAVOURITE IS WAITING</span><h2>Ready to find<br><em>something good?</em></h2></div><a href="${pageContext.request.contextPath}/register-page" class="index-primary-button">Join AMZ <span aria-hidden="true">→</span></a><div class="cta-decoration" aria-hidden="true">✳</div></section>
</main>

<footer class="index-footer"><a class="index-logo" href="${pageContext.request.contextPath}/">amz<span>.</span></a><p>Your everyday shopping destination.</p><div class="index-footer-links"><a href="${pageContext.request.contextPath}/login">Login</a><a href="${pageContext.request.contextPath}/register-page">Register</a></div><small>© 2026 AMZ Shopping. All rights reserved.</small></footer>
</body>
</html>
