<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="viewCategory.aspx.cs" Inherits="TechFix.viewCategory" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="utf-8" />
    <title>View Products & Categories</title>
    <style>
        body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
    background-color: #f4f4f4;
}

.container {
    width: 80%;
    margin: 0 auto;
}

h1 {
    text-align: center;
    color: #333;
    margin-top: 20px;
    margin-bottom: 20px;
}

.categories, .products {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
}

.category-card, .product-card {
    background-color: #fff;
    padding: 15px;
    margin: 10px;
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
    flex: 1 0 30%;
    max-width: 30%;
    text-align: center;
}

.category-card img, .product-card img {
    max-width: 100%;
    height: auto;
}

h3 {
    font-size: 1.2em;
    color: #333;
}

p {
    font-size: 1em;
    color: #666;
}

.category-card img, .product-card img {
    border-radius: 8px;
    height: 150px;
    object-fit: cover;
}
</style>
</head>
<body>
    <div class="container">
        <h1>Categories</h1>
        <div class="categories">
            <asp:Repeater ID="rptCategories" runat="server">
                <ItemTemplate>
                    <div class="category-card">
                        <img src='<%# ResolveUrl(Eval("CategoryImage").ToString()) %>' alt='<%# Eval("CategoryName") %>' />
                        <h3><%# Eval("CategoryName") %></h3>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <h1>Products</h1>
        <div class="products">
            <asp:Repeater ID="rptProducts" runat="server">
                <ItemTemplate>
                    <div class="product-card">
                        <img src='<%# ResolveUrl(Eval("ProductImage").ToString()) %>' alt='<%# Eval("ProductName") %>' />
                        <h3><%# Eval("ProductName") %></h3>
                        <p>Price: Rs<%# Eval("Price") %></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</body>
</html>