<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Log in | AMZ</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-page">

<main class="login-shell">
    <section class="login-card">
        <a class="login-brand" href="${pageContext.request.contextPath}/">
            amz<span>.</span>
        </a>

        <header class="login-heading">
            <p class="login-eyebrow">WELCOME BACK</p>
            <h1>Log in to AMZ</h1>
            <p>Access your account and continue shopping.</p>
        </header>

        <c:if test="${not empty msg}">
            <div class="login-message" role="status">${msg}</div>
        </c:if>

        <form class="login-form"
              action="${pageContext.request.contextPath}/verify-login"
              method="get">

            <div class="login-field">
                <label for="username">Username</label>
                <input id="username" name="username" type="text"
                       placeholder="Enter your username"
                       autocomplete="username" required>
            </div>

            <div class="login-field">
                <label for="password">Password</label>
                <input id="password" name="password" type="password"
                       placeholder="Enter your password"
                       autocomplete="current-password" required>
            </div>

            <button class="login-submit" type="submit">
                Log in <span aria-hidden="true">→</span>
            </button>

            <p class="login-register">
                New to AMZ?
                <a href="${pageContext.request.contextPath}/register-page">Create an account</a>
            </p>
        </form>
    </section>
</main>

</body>
</html>