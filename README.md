# AMZ Shopping

AMZ Shopping is an online shopping application project. This README describes the intended application flow based on the supplied ShopMate shopping application requirements and the Gmail SMTP setup shared for this project. The application source was not available during documentation preparation, so verify framework versions, route names, database schema, and feature completion against the repository before publishing.

## Project overview

The application is organized as a browser-based shopping system with separate presentation, request handling, business logic, persistence, and database responsibilities.

```text
Browser UI → Controller / API → Service → Repository / DAO → Database
```

The intended modules are:

- User registration, login, and logout
- Product browsing and product management
- Shopping cart
- Checkout and order management
- Administrator functions
- Email notification after a successful order, if enabled in the source

## End-to-end customer flow

1. **Open the store** — the customer views available products.
2. **Register or log in** — account details are submitted and validated by the application.
3. **Browse products** — the customer views product information and selects an item.
4. **Add to cart** — selected products and quantities are kept in the cart.
5. **Review the cart** — the customer checks items, quantities, and totals, and updates/removes items as supported.
6. **Checkout** — the customer confirms order details and submits the order.
7. **Process the order** — the request passes through the controller and service layers; product/order data is validated and saved through the repository/database layer.
8. **Show confirmation** — the application displays the result of the order operation.
9. **Send email (when configured)** — the application can send an order-related email using Gmail SMTP. Credentials must be supplied through environment variables and must never be committed.
10. **View/manage orders** — the customer or administrator uses the available order screens according to their role.

```text
Customer
  → Browse product
  → Add item to cart
  → Review cart
  → Checkout
  → Controller/API
  → Service validation and order processing
  → Repository/DAO
  → Database saves order
  → Confirmation shown
  → Optional confirmation email
```

## Application layers

| Layer | Responsibility |
|---|---|
| Presentation | Browser pages and forms for login, products, cart, checkout, and admin screens |
| Controller / API | Receives browser requests and returns pages or API responses |
| Service | Applies business rules and coordinates product, cart, user, and order operations |
| Repository / DAO | Reads and writes application data |
| Database | Stores users, products, and orders (and any other entities used by the implementation) |

## Main modules

### User management

Supports account registration and login. The implementation should validate submitted values and enforce the application's authentication and authorization rules.

### Product management

Provides product data for browsing and may provide administrator operations to create, edit, or remove products, depending on the implementation.

### Cart

Collects selected products and quantities before checkout. The cart may be session-based or stored in the database; confirm the repository implementation.

### Orders and checkout

Accepts the checkout request, validates the data, creates an order, stores it, and displays a confirmation/result. Order status and payment behavior depend on the actual project implementation.

### Admin

Provides administrative access to the management functions implemented in the project. Admin routes/screens should be restricted to authorized users.

### Email notifications

If order email notifications are implemented, configure SMTP as described below. Never place an App Password or regular account password in tracked files.

## Technology stack

The exact stack and versions must be confirmed from the project files. The supplied shopping requirement describes a browser UI and a layered backend with a relational database. The prior setup instructions in this chat refer to Spring Boot mail configuration; include Spring Boot, Java, Maven, database, and frontend technologies here only after checking `pom.xml`/build files and source.

## Prerequisites

Confirm the versions used by this repository before running it. A typical Spring Boot project may require:

- A compatible JDK
- Maven (or the Maven wrapper if the repository includes it)
- A database server and an application database
- Node.js/npm only if the frontend is a separate React application
- Gmail 2-Step Verification and a Gmail App Password only when Gmail SMTP notifications are enabled

## Configuration

### Database

Set the database URL, username, and password using the configuration mechanism expected by the project. Do not commit real credentials. If the project uses Spring Boot environment placeholders, a local configuration might look like:

```properties
spring.datasource.url=${DB_URL}
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}
```

Use the database driver and schema/migration setup already defined by the repository.

### Gmail SMTP (optional)

Create a Google App Password after enabling 2-Step Verification. Do not use the regular Gmail password. Keep the email and App Password in your operating-system environment variables:

- `AMZ_MAIL_USERNAME` — Gmail address used to send mail
- `AMZ_MAIL_APP_PASSWORD` — Google-generated App Password (remove spaces if shown)

For Spring Boot, the mail settings can be configured in `src/main/resources/application.properties`:

```properties
spring.mail.host=smtp.gmail.com
spring.mail.port=587
spring.mail.username=${AMZ_MAIL_USERNAME}
spring.mail.password=${AMZ_MAIL_APP_PASSWORD}
spring.mail.properties.mail.smtp.auth=true
spring.mail.properties.mail.smtp.starttls.enable=true
spring.mail.properties.mail.smtp.connectiontimeout=5000
spring.mail.properties.mail.smtp.timeout=5000
spring.mail.properties.mail.smtp.writetimeout=5000
```

The project must include `spring-boot-starter-mail` for Spring Boot's `JavaMailSender` auto-configuration. Check that the dependency and mail-sending code are actually present before expecting emails to work.

**Security:** never add real database passwords, Gmail credentials, App Passwords, tokens, or `.env` files with secrets to Git. If a credential has ever been committed, revoke/rotate it.

## Run the application

The exact run commands depend on the repository layout. For a Maven Spring Boot backend, commonly:

```bash
./mvnw spring-boot:run
```

On Windows:

```powershell
.\mvnw.cmd spring-boot:run
```

If there is no Maven wrapper, use the installed Maven command:

```bash
mvn spring-boot:run
```

Open the application using the local URL and port configured in `application.properties` after the Spring Boot application starts.

## Project structure

The project uses JSP views under `src/main/webapp/WEB-INF/views/`. The structure below follows the Eclipse project layout shown for AMZ Shopping:

```text
src/main/java/
├── com.tka/
├── com.tka.aspect/
├── com.tka.controller/
├── com.tka.model/
├── com.tka.repo/
└── com.tka.service/
src/main/resources/
├── static/
│   ├── css/
│   │   └── style.css
│   ├── images/
│   ├── templates/
│   └── application.properties
src/main/webapp/
└── WEB-INF/
    └── views/
        └── *.jsp
```

JSP pages belong in `WEB-INF/views/`; controllers handle incoming requests and return the corresponding JSP view. CSS and image assets are served from `src/main/resources/static/`. The `templates/` folder is present in the project explorer, while JSP pages are kept in their separate `webapp/WEB-INF/views/` location.

## Git and contribution workflow

1. Clone the repository.
2. Create a feature branch.
3. Configure local database and optional email credentials outside tracked source files.
4. Implement the change in the layer responsible for it.
5. Run the build and any checks documented by the project.
6. Review `git status` and confirm no passwords, tokens, generated output, or local-only configuration will be committed.
7. Commit and push the branch, then open a pull request.

Before the first push, inspect `.gitignore` and ensure local configuration and build output are excluded where appropriate. Keep a safe template such as `application-example.properties` with placeholders if contributors need a configuration example.

## Current documentation note

This README documents the complete intended shopping flow from the supplied shopping requirements and setup context. The AMZ Shopping source could not be located in the available workspace, so implementation details such as actual routes, entity names, database tables, payment integration, UI pages, and email trigger behavior have not been verified. Update those details from the source before presenting them as implemented features.


---

**Created by Maireyee Patil**
