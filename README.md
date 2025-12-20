🛒 Online Shopping App (Ruby on Rails)

A full-stack Online Shopping Application built with Ruby on Rails, designed to deliver a smooth and intuitive e-commerce experience. This project demonstrates practical implementation of MVC architecture, user authentication, product and order management, and admin workflows, wrapped in a responsive and visually engaging UI.

🚀 Overview

The Online Shopping App allows customers to browse products, manage a shopping cart, and place orders seamlessly, while administrators can efficiently manage catalog items through a dedicated dashboard. The application is containerized using Docker and supports Progressive Web App (PWA) capabilities for enhanced usability.

This project showcases real-world backend logic, frontend responsiveness, and deployment readiness—making it a strong demonstration of full-stack Rails development.

✨ Key Features
👤 Customer Experience

Responsive Homepage

Clean, modern UI optimized for both desktop and mobile devices.

Includes a branded header, hero section, and intuitive navigation.

Product Catalog

Browse products with images, descriptions, and pricing.

Search functionality for quick product discovery.

Shopping Cart

Add and manage items before checkout.

Persistent cart experience during the session.

Order Checkout

Simple and secure order placement.

Collects essential customer details (name, email, address).

🛠️ Admin Capabilities

Product Management (CRUD)

Create, update, view, and delete products and books.

Manage pricing, descriptions, and product images.

Admin Dashboard

Centralized interface for catalog maintenance.

Ensures accurate and up-to-date inventory control.

📱 Progressive Web App (PWA)

Configured with a web manifest.

Installable on supported devices for an app-like experience.

🧰 Tech Stack

Backend: Ruby on Rails (MVC architecture)

Frontend: HTML, CSS (custom styling with fancy.css)

Database: SQLite (configurable to PostgreSQL)

Authentication: Rails-based user handling

Deployment: Docker, Kamal-ready

PWA: Web manifest configuration

📦 Project Setup
Prerequisites

Ruby: Version 3.2.2 (as defined in .ruby-version)

Bundler

SQLite (default)

Installation
git clone https://github.com/vpatil15/OnlineShoppingApp.git
cd OnlineShoppingApp
bundle install

Database Configuration
rails db:migrate
rails db:seed   # optional

Run the Application
rails server


Access the app at:
👉 http://localhost:3000

🧪 Testing

Run the test suite using:

rails test


Unit and integration tests can be extended to improve coverage.

🐳 Deployment

Includes a Dockerfile for containerized deployments.

Can be deployed using Kamal or any Docker-compatible platform.

Suitable for cloud hosting and production environments.

📌 Future Enhancements

User authentication with role-based access control

Payment gateway integration

Order history and tracking

Product reviews and ratings

Performance optimization and caching

📄 License

This project is licensed under the MIT License.
Feel free to fork, modify, and use it for learning or production purposes.

🤝 Contributions

Contributions are welcome!
Please fork the repository, create a feature branch, and submit a pull request.

⭐ If you find this project useful, consider starring the repository
