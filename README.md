# 🛒 Grocery Store E-Commerce Website

A full online grocery store built with **PHP, MySQL and Bootstrap**: customers can browse, search and buy products, and an admin panel manages the whole store.

> 📚 **Learning project (2023).** I built this to learn full-stack web development with PHP and MySQL. It runs on a local server and is not meant for production use.

> 🔁 **Next step:** I started rebuilding this store in Laravel: [grocery-store-laravel](https://github.com/Ak11-khan/grocery-store-laravel).

![PHP](https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap_5-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)

## 📸 Screenshots

**Home page**
![Home page with products](images/screenshots/home.png)

**Shopping cart**
![Shopping cart](images/screenshots/cart.png)

**Admin panel: all products**
![Admin panel product list](images/screenshots/admin-products.png)

*Screenshots use the sample data from `database/mystore.sql`.*

## ✨ Features

**For customers**
- Browse products, filter by category and brand, and search
- Product details page
- Shopping cart: add, update quantities and remove items
- Account: register, log in, edit profile, delete account
- Checkout and order history
- Payment confirmation (cash on delivery and other payment modes)

**Admin panel**
- Add, edit and delete products (with up to 3 images each)
- Manage categories and brands
- View all orders, payments and users
- Delete orders

## 🛠 Tech Stack

| Area | Tools |
|---|---|
| Backend | PHP |
| Database | MySQL |
| Frontend | HTML, CSS, Bootstrap 5, JavaScript, Font Awesome |
| Server | Apache (XAMPP) |

## 📁 Project Structure

```
├── index.php              Home page with products
├── cart.php               Shopping cart
├── product_details.php    One product
├── search_product.php     Search results
├── display_all.php        All products
├── admin/                 Admin panel (products, categories, brands, orders, users)
├── users_area/            Login, registration, profile, checkout, payment
├── functions/             Shared PHP functions
├── includes/              Database connection and footer
└── images/                Logo and site images
```

## ▶️ Run it locally

1. Install [XAMPP](https://www.apachefriends.org/) and start **Apache** and **MySQL**.
2. Copy this folder into `xampp/htdocs/`.
3. In phpMyAdmin, click **Import** and choose `database/mystore.sql`. It creates the `Mystore` database with all tables and sample products.
4. Open `http://localhost/grocery-store-php/` in your browser.

Demo customer login: **demo_user** / **demo123**

The database connection settings are in `includes/connect.php`.

## 👩‍💻 Author

**Arfa Khan**: [LinkedIn](https://www.linkedin.com/in/arfa-khan1) · [GitHub](https://github.com/Ak11-khan)
