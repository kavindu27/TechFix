<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="TechFix.Categories" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
   <title>TechFix</title>
    <link rel="stylesheet" href="Style.css"/>
</head>
<body>

    <!-- Header -->
    <header>
        <div class="container">
            <h1>Categories <a href="Home.aspx"" class="back-home-btn">Back to Homepage</a></h1>
            
        </div>
    </header>

    <!-- Categories Section -->
    <section class="categories">
        <div class="container">
            <div class="category-grid">
                <div class="category-item">
                    <h3>Category 1</h3>
                    <img src="imges/laptop1.jpeg" alt="Real-time Inventory" />
                    <p>Laptops</p>
              </div>
                <div class="category-item">
                    <h3>Category 2</h3>
                    <img src="imges/ram.jpeg" alt="Real-time Inventory" />
                    <p>Computer Hardware</p>
                </div>
                <div class="category-item">
                    <h3>Category 3</h3>
                    <img src="imges/pc.jpeg" alt="Real-time Inventory" />
                    <p>PC</p>
                </div>
                <div class="category-item">
                    <h3>Category 4</h3>
                    <img src="imges/Tablets.jpeg" alt="Real-time Inventory" />
                    <p>Tablets</p>
                </div>
                <!-- Add more category items as needed -->
            </div>
        </div>
    </section>

</body>
</html>
