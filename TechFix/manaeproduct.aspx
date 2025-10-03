<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="manaeproduct.aspx.cs" Inherits="TechFix.manaeproduct" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Manage Category</title>
    <style>
        /* General Styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            color: #333;
        }

        .container {
            width: 90%;
            max-width: 600px;
            margin: 50px auto;
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: #444;
        }

        label {
            font-weight: bold;
            margin-bottom: 5px;
            display: block;
        }

        /* Input fields */
        .input-text {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
        }

        /* File Upload */
        input[type="file"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
        }

        /* Submit Button */
        .btn-submit {
            width: 100%;
            padding: 12px;
            background-color: #444;
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn-submit:hover {
            background-color: #666;
        }

        .btn-delete {
            width: 100%;
            padding: 12px;
            background-color: #e74c3c;
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn-delete:hover {
            background-color: #c0392b;
        }

        hr {
            margin: 50px 0;
        }
        .container {
            width: 90%;
            max-width: 600px;
            margin: 50px auto;
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: #444;
        }

        label {
            font-weight: bold;
            margin-bottom: 5px;
            display: block;
        }

        /* Input fields */
        .input-text {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
        }

        /* File Upload */
        input[type="file"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
        }

        /* Submit Button */
        .btn-submit {
            width: 100%;
            padding: 12px;
            background-color: #444;
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn-submit:hover {
            background-color: #666;
        }

        .btn-delete {
            width: 100%;
            padding: 12px;
            background-color: #e74c3c;
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn-delete:hover {
            background-color: #c0392b;
        }

        hr {
            margin: 50px 0;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">
        <div class="container">
            <!-- Section to Update a Category -->
            <div class="section">
                <h1>Update Category</h1>

                <label for="ddlCategory">Select Category:</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="input-text"></asp:DropDownList><br /><br />

                <label for="txtCategoryName">Category Name:</label>
                <asp:TextBox ID="txtCategoryName" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

                <label for="fuCategoryImage">Update Category Image:</label>
                <asp:FileUpload ID="fuCategoryImage" runat="server" CssClass="input-text" /><br /><br />

                <asp:Button ID="btnUpdateCategory" runat="server" Text="Update Category" OnClick="btnUpdateCategory_Click" CssClass="btn-submit" />
            </div>
            </div>

            <hr />

            <!-- Section to Delete a Category -->
            <div class="section">
                <h1>Delete Category</h1>

                <label for="ddlDeleteCategory">Select Category:</label>
                <asp:DropDownList ID="ddlDeleteCategory" runat="server" CssClass="input-text"></asp:DropDownList><br /><br />

                <asp:Button ID="btnDeleteCategory" runat="server" Text="Delete Category" OnClick="btnDeleteCategory_Click" CssClass="btn-delete" />
            </div>

            <div class="container">
            <!-- Section to Update a Product -->
            <div class="section">
                <h1>Update Product</h1>

                <label for="ddlProduct">Select Product:</label>
                <asp:DropDownList ID="ddlProduct" runat="server" CssClass="input-text"></asp:DropDownList><br /><br />

                <label for="txtProductName">Product Name:</label>
                <asp:TextBox ID="txtProductName" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

                <label for="ddlCategory">Category:</label>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="input-text"></asp:DropDownList><br /><br />

                <label for="txtPrice">Price:</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

                <label for="fuProductImage">Update Product Image:</label>
                <asp:FileUpload ID="fuProductImage" runat="server" CssClass="input-text" /><br /><br />

                <asp:Button ID="btnUpdateProduct" runat="server" Text="Update Product" OnClick="btnUpdateProduct_Click" CssClass="btn-submit" />
            </div>

            <hr />

            <!-- Section to Delete a Product -->
            <div class="section">
                <h1>Delete Product</h1>

                <label for="ddlDeleteProduct">Select Product:</label>
                <asp:DropDownList ID="ddlDeleteProduct" runat="server" CssClass="input-text"></asp:DropDownList><br /><br />

                <asp:Button ID="btnDeleteProduct" runat="server" Text="Delete Product" OnClick="btnDeleteProduct_Click" CssClass="btn-delete" />
            </div>
        </div>
    </form>
</body>
</html>
