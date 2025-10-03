<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ContactUs.aspx.cs" Inherits="TechFix.ContactUs" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - TechFix</title>
    <style>
        body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
    background-color: #f4f4f4;
}

header {
    background-color: #2c3e50;
    color: white;
    text-align: center;
    padding: 20px;
}

h1 {
    margin: 0;
}

section {
    margin: 20px;
    padding: 20px;
    background-color: white;
    border-radius: 8px;
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

h2 {
    color: #2c3e50;
}

.contact-info, .contact-form, .about-section, .mission-section, .values-section {
    margin-bottom: 20px;
}

.contact-details p {
    font-size: 16px;
    margin: 5px 0;
}

.form-group {
    margin-bottom: 15px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 5px;
}

input[type="text"], input[type="email"], textarea {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 4px;
    box-sizing: border-box;
}

button {
    background-color: #2c3e50;
    color: white;
    padding: 10px 15px;
    border: none;
    border-radius: 4px;
    cursor: pointer;
}

button:hover {
    background-color: #34495e;
}

ul {
    list-style: none;
    padding: 0;
}

ul li {
    margin-bottom: 10px;
    font-size: 16px;
}

footer {
    background-color: #2c3e50;
    color: white;
    text-align: center;
    padding: 10px;
    /*position: absolute;*/
    bottom: 0;
    width: 100%;
}

    </style>
</head>
<body>
    <header>
        <h1>Contact TechFix</h1>
    </header>

    <section class="contact-info">
        <h2>Get In Touch</h2>
        <p>We’d love to hear from you! Whether you have a question about services, pricing, or anything else, our team is ready to answer all your questions.</p>
        <div class="contact-details">
            <p><strong>Address:</strong> 123 Tech Street, Colombo, Sri Lanka</p>
            <p><strong>Phone:</strong> +94 123 456 789</p>
            <p><strong>Email:</strong> contact@techfix.com</p>
        </div>
    </section>

    <section class="contact-form">
        <h2>Send Us a Message</h2>
        <form id="form1" runat="server">
        <div>
            <asp:Label ID="lblStatus" runat="server" Text=""></asp:Label><br /><br />

            <asp:Label ID="lblName" runat="server" Text="Name"></asp:Label><br />
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox><br /><br />

            <asp:Label ID="lblEmail" runat="server" Text="Email"></asp:Label><br />
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox><br /><br />

            <asp:Label ID="lblMessage" runat="server" Text="Message"></asp:Label><br />
            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5"></asp:TextBox><br /><br />

            <asp:Button ID="btnSubmit" runat="server" Text="Send Message" OnClick="SubmitForm_Click" />
        </div>
    </form>
    </section>
     <section class="about-section">
        <h2>Who We Are</h2>
        <p>TechFix is a leading provider of computer repair and custom-built solutions in Colombo. Since our inception, we have dedicated ourselves to offering top-quality technical services that meet the needs of our customers.</p>
    </section>

    <section class="mission-section">
        <h2>Our Mission</h2>
        <p>At TechFix, our mission is to provide reliable and affordable computer repair services, hardware upgrades, and custom builds to help both individuals and businesses stay ahead in the ever-evolving technology landscape.</p>
    </section>

    <section class="values-section">
        <h2>Our Values</h2>
        <ul>
            <li><strong>Integrity:</strong> We value transparency and honesty in every interaction.</li>
            <li><strong>Excellence:</strong> We strive for the highest standards in all our services.</li>
            <li><strong>Customer Satisfaction:</strong> Our priority is ensuring customer happiness and loyalty.</li>
        </ul>
    </section>


   <footer>
        <p>&copy; 2024 TechFix. All rights reserved.</p>
    </footer> 
</body>

</html>
