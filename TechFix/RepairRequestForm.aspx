<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RepairRequestForm.aspx.cs" Inherits="TechFix.RepairRequestForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Repair Request Form</title>
    <style>
        body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    padding: 20px;
}

.repair-form-container {
    background-color: #fff;
    padding: 20px;
    margin: 0 auto;
    max-width: 500px;
    border-radius: 5px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 5px;
    font-weight: bold;
}

.form-control {
    width: 100%;
    padding: 10px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.btn-primary {
    width: 100%;
    padding: 10px;
    background-color: #28a745;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.btn-primary:hover {
    background-color: #218838;
}

    </style>
</head>
<body>
    <div class="repair-form-container">
        <h2>Submit a Repair Request</h2>
        <form id="repairRequestForm" runat="server">
            <label for="customerName">Customer Name</label>
            <asp:TextBox ID="CustomerName" runat="server" CssClass="form-control" required="required"></asp:TextBox>

            <label for="repairType">Repair Type</label>
            <asp:TextBox ID="RepairType" runat="server" CssClass="form-control" required="required"></asp:TextBox>

            <label for="description">Description</label>
            <asp:TextBox ID="Description" runat="server" TextMode="MultiLine" CssClass="form-control" required="required"></asp:TextBox>

            <label for="status">Status</label>
            <asp:DropDownList ID="Status" runat="server" CssClass="form-control">
                <asp:ListItem Value="Pending" Text="Pending" />
                <asp:ListItem Value="In Progress" Text="In Progress" />
                <asp:ListItem Value="Completed" Text="Completed" />
            </asp:DropDownList>

            <asp:Button ID="SubmitButton" runat="server" Text="Submit Request" CssClass="btn btn-primary" OnClick="SubmitButton_Click" />
        </form>
    </div>
</body>
</html>
