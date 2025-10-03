<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="TechFix.AdminLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admin Login</title>
    <link rel="stylesheet" href="Loginregister.css"/>
</head>
<body>
    <div class="container">
        <h2>Admin Login</h2>
        <form id="adminLoginForm" runat="server">
            <div class="form-group">
                <label for="adminUsername">Admin Username:</label>
                <asp:TextBox ID="txtAdminUsername" runat="server" CssClass="form-control" required="required"></asp:TextBox>
            </div>
            <div class="form-group">
                <label for="adminPassword">Password:</label>
                <asp:TextBox ID="txtAdminPassword" TextMode="Password" runat="server" CssClass="form-control" required="required"></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Button ID="btnAdminLogin" runat="server" Text="Login" OnClick="AdminLogin_Click" CssClass="btn btn-primary" />
            </div>
        </form>
        <p> HOME <a href="Home.aspx">HOME</a></p>
    </div>
</body>
</html>
