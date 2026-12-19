
# 🌱 ECOSPROUT – Online Plant Nursery & Management System

> Grow Green. Live Better.

## 📖 Project Overview

ECOSPROUT is a full-stack web-based plant nursery and management system designed to provide customers with a convenient online plant shopping experience while enabling nursery administrators and staff to manage inventory, orders, customers, and business operations.

The platform promotes sustainable living and gardening through an online plant marketplace, educational blogs, gardening workshops, and customer support services.

## ✨ Key Features

### 🛒 Customer Portal

- User registration and login
- Browse and explore plant collections
- Plant category filtering
- Detailed plant information
- Shopping cart management
- Online checkout
- Multiple payment method options
- Order history and status tracking
- Customer profile management
- Password management
- Gardening workshop registration
- Gardening blogs and comments
- Newsletter subscription
- Customer inquiries and contact forms

### 🛡️ Admin Portal

- Administrative dashboard
- Plant inventory management
- Add, update, and delete plants
- Plant image uploads
- Customer management
- User account management
- Order management
- Order status updates
- Workshop management
- Workshop registration monitoring
- Business reports
- Customer inquiry management

### 👨‍🌾 Staff Portal

- Dedicated staff dashboard
- Plant inventory monitoring
- Stock management
- Nursery operation management

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| HTML5 | Website structure |
| CSS3 | Styling and responsive design |
| JavaScript | Client-side functionality |
| PHP | Backend development |
| MySQL | Database management |
| PDO | Database connectivity |
| JSON API | Frontend and backend communication |
| Font Awesome | Icons |
| XAMPP | Local development environment |
| Git & GitHub | Version control |

## 🏗️ System Architecture

ECOSPROUT follows a client-server architecture with separate frontend, backend, API, and database components.

```text
Customer / Admin / Staff
          |
          v
Frontend (HTML, CSS, JavaScript)
          |
          v
PHP Backend & API Endpoints
          |
          v
PDO Database Connection
          |
          v
MySQL Database
```

## 📂 Project Structure

```text
ecosprout/
│
├── admin/
├── api/
│   ├── admin/
│   ├── auth/
│   ├── blog/
│   ├── cart/
│   ├── contact/
│   ├── orders/
│   ├── plants/
│   ├── staff/
│   ├── users/
│   └── workshops/
│
├── assets/
│   └── fonts/
│
├── config/
│   ├── db.php
│   ├── session.php
│   └── ecosprout_db.sql
│
├── img/
│   └── plants/
│
├── includes/
│
├── index.php
├── about.php
├── shop.php
├── plant-details.php
├── cart.php
├── checkout.php
├── orders.php
├── login.php
├── register.php
├── profile.php
├── blog.php
├── blog-details.php
├── workshops.php
├── contact.php
├── adminDashboard.php
├── staffDashboard.php
├── superAdminDashboard.php
├── api.js
├── style.css
├── responsive.css
├── admin.css
├── login.css
└── README.md
```

## 🗄️ Database Structure

The system uses a MySQL relational database named `ecosprout_db`.

| Table | Description |
|-------|-------------|
| users | User accounts and roles |
| plants | Plant product information |
| plant_categories | Plant classifications |
| cart | Customer shopping cart |
| orders | Customer orders |
| order_items | Individual order products |
| workshops | Gardening workshop details |
| workshop_registrations | Workshop participants |
| blog_posts | Gardening blog articles |
| blog_categories | Blog classifications |
| blog_comments | Customer comments |
| plant_inquiries | Customer inquiries |
| newsletter_subscribers | Newsletter subscriptions |

## 🚀 Getting Started

### Prerequisites

Make sure the following software is installed:

- XAMPP
- Apache Web Server
- PHP
- MySQL or MariaDB
- phpMyAdmin
- Modern web browser
- Visual Studio Code (optional)
- Git (optional)

### Step 1: Clone the Repository

```bash
git clone https://github.com/masfak914-coder/ECOSPROUT.git
```

Alternatively, download the repository as a ZIP file from GitHub.

### Step 2: Extract the Project

Extract the included `ecosprout.zip` file.

Place the extracted application files inside a folder named `ecosprout` in your XAMPP `htdocs` directory.

**Windows:**

```text
C:\xampp\htdocs\ecosprout
```

**macOS:**

```text
/Applications/XAMPP/xamppfiles/htdocs/ecosprout
```

### Step 3: Start XAMPP

Open the XAMPP Control Panel and start:

- Apache
- MySQL

### Step 4: Configure the Database

Open phpMyAdmin:

```text
http://localhost/phpmyadmin
```

Create a new database named:

```sql
CREATE DATABASE ecosprout_db;
```

Import the provided database file:

```text
ecosprout_db.sql
```

The SQL file contains the database structure and initial data required by the application.

### Step 5: Configure Database Connection

Open the following file:

```text
config/db.php
```

Update the database credentials according to your local environment:

```php
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'ecosprout_db');
define('DB_CHARSET', 'utf8mb4');
```

These credentials are intended for local XAMPP development only.

### Step 6: Run the Application

Open your web browser and navigate to:

```text
http://localhost/ecosprout/
```

## 👥 User Roles

| Role | Responsibilities |
|------|------------------|
| Customer | Browse plants, place orders, register for workshops, and manage profiles |
| Staff | Monitor inventory and manage nursery operations |
| Admin | Manage users, plants, orders, workshops, and reports |

## 💳 Payment Methods

The checkout system supports the following payment method selections:

- Cash on Delivery
- Bank Transfer
- Card Payment

The current implementation records the selected payment method and order details. Live payment gateway integration is not included.

## 📦 Order Management

The system supports multiple order statuses:

- Pending
- Confirmed
- Processing
- Shipped
- Delivered
- Cancelled

Customers can view their order history, while authorized administrators can manage order status updates.

## 🌿 Gardening Workshops

ECOSPROUT includes a gardening workshop module that allows customers to explore and register for educational gardening sessions.

Supported workshop levels include:

- Beginner
- Intermediate
- Advanced
- Online

## 📝 Blog & Educational Resources

The platform includes a gardening blog module designed to share educational content related to:

- Plant care
- Gardening techniques
- Sustainable living
- Plant maintenance
- Environmental awareness

Customers can browse blog articles and submit comments.

## 🔐 Security Features

- Bcrypt password hashing
- Password verification
- PHP session-based authentication
- Role-based access mechanisms
- PDO prepared statements
- User account status management
- Server-side input validation

Additional security testing and production configuration are recommended before deploying the application publicly.

## 📱 Responsive Design

ECOSPROUT includes responsive CSS styling designed to support:

- Desktop computers
- Laptops
- Tablets
- Mobile phones

## 🌍 Project Objectives

- Promote sustainable and environmentally friendly living.
- Simplify online plant purchasing.
- Digitize nursery management operations.
- Improve plant inventory management.
- Provide gardening education and resources.
- Improve communication between customers and nursery staff.

## ⚡ Project Highlights

- Full-stack web application
- Multi-role authentication system
- Dedicated administrative and staff dashboards
- Relational database architecture
- Modular PHP API endpoints
- E-commerce shopping cart and checkout
- Plant inventory management
- Workshop registration system
- Blog and comment functionality
- Customer inquiry management
- Responsive user interface

## 🔮 Future Enhancements

- Secure online payment gateway integration
- Automated email notifications
- Real-time delivery tracking
- Plant recommendation system
- AI-powered plant care assistant
- Customer product reviews and ratings
- Advanced sales analytics
- Wishlist functionality
- Automated inventory alerts
- Cloud deployment
- Mobile application integration
- Enhanced security and automated testing

## 🎯 Learning Outcomes

This project demonstrates practical skills in:

- Full-stack web development
- Frontend and backend integration
- PHP programming
- MySQL database design
- Relational database management
- API development
- User authentication and authorization
- E-commerce system development
- CRUD operations
- Session management
- Responsive web design
- UI/UX design
- Software development
- Git and GitHub version control

## 👨‍💻 Author

**Mohamed Asfak**

- GitHub: [@masfak914-coder](https://github.com/masfak914-coder)
- Repository: [ECOSPROUT](https://github.com/masfak914-coder/ECOSPROUT)

## 🤝 Contributions

Contributions, suggestions, and feedback are welcome.

Feel free to fork this repository, improve the project, and submit a pull request.

## ⭐ Support

If you find this project useful, consider giving the repository a star on GitHub!

---

<p align="center">
  <strong>🌱 ECOSPROUT — Grow Green. Live Better. 🌱</strong>
</p>

<p align="center">
  Designed & Developed by Mohamed Asfak
</p>
