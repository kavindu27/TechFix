<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="TechFix.Home" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
   <title>TechFix</title>
    <link rel="stylesheet" href="Style.css"/>
</head>
<body>

    <!-- Header Section -->
    <header>
        <div class="container">
            <!-- Logo -->
            <div class="logo">
                <img src="imges/logoN.png" alt="TechFix Logo"/>
            </div>
            
            <!-- Navigation Bar -->
            <nav class="navbar">
                <ul>
                    <li><a href="Home.aspx">Home</a></li>
                    <li><a href="viewCategory.aspx">Categories</a></li>
                    <li><a href="ContactUs.aspx">Contact Us</a></li>
                    <li><a href="AdminLogin.aspx">AdminLogin</a></li>
                    <li><a href="Login.aspx">Login/Register</a></li>

                </ul>
            </nav>
        </div>
    </header>


     <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>TechFix</h1>
            <p>Compare prices, view Catergories, and automate orders with ease.</p>
            <div class="cta-buttons">
                <a href="Categories.aspx" class="btn">Categories</a>
            </div>
        </div>
    </section>

    <!-- Key Features Section -->
    <section class="key-features">
        <div class="feature">
            <img src="imges/quote.png" alt="Centralized Quoting"/>
            <h3>Centralized Quoting</h3>
            <p>Request quotes from multiple suppliers in one place.</p>
        </div>
        <div class="feature">
            <img src="imges/inven.png" alt="Real-time Inventory"/>
            <h3>Real-time Inventory</h3>
            <p>Access up-to-date inventory levels from all suppliers.</p>
        </div>
        <div class="feature">
            <img src="imges/order.png" alt="Automated Ordering"/>
            <h3>Automated Ordering</h3>
            <p>Place orders quickly and track them effortlessly.</p>
        </div>
    </section>

</body>
</html>
