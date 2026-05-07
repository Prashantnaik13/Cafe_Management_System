<%@ Page Title="Register" Language="C#" MasterPageFile="~/Master.master" AutoEventWireup="true"
    CodeBehind="Registration.aspx.cs" Inherits="Registration" %>

<asp:Content ID="RegisterContent" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .reg-wrapper {
        width: 100%;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 60px 20px;
        background: #f4f4f4;
    }

    .reg-box {
        background: white;
        width: 420px;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        font-family: 'Montserrat', sans-serif;
    }

    .reg-title {
        text-align: center;
        font-size: 28px;
        font-weight: 800;
        margin-bottom: 20px;
        color: #2b1d17;
    }

    .reg-box label {
        margin-top: 10px;
        font-weight: 600;
        display: block;
    }

    .reg-box input[type="text"],
    .reg-box input[type="password"],
    .reg-box input[type="email"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        margin-bottom: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
    }

    .reg-btn {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        border: none;
        border-radius: 8px;
        background: #2b1d17;
        color: white;
        font-size: 18px;
        font-weight: bold;
        cursor: pointer;
    }

    .reg-btn:hover {
        background: #4a342c;
    }

    .text-danger {
        color: red;
        font-size: 18px;
        font-weight: bold;
    }
</style>

<div class="reg-wrapper">
    <div class="reg-box">

        <div class="reg-title">Create Your Account</div>

        <!-- FULL NAME -->
        <label>Full Name</label>
        <asp:TextBox ID="txtFullName" runat="server" Placeholder="Full Name" />
        <asp:RequiredFieldValidator ControlToValidate="txtFullName" runat="server"
            ErrorMessage="Full name is required" CssClass="text-danger small" />

        <!-- USERNAME -->
        <label>Username</label>
        <asp:TextBox ID="txtUsername" runat="server" Placeholder="Username" />
        <asp:RequiredFieldValidator ControlToValidate="txtUsername" runat="server"
            ErrorMessage="Username is required" CssClass="text-danger small" />

        <!-- EMAIL -->
        <label>Email Address</label>
        <asp:TextBox ID="txtEmail" runat="server" Placeholder="Email Address" />
        <asp:RequiredFieldValidator ControlToValidate="txtEmail" runat="server"
            ErrorMessage="Email is required" CssClass="text-danger small" />
        <asp:RegularExpressionValidator runat="server"
            ControlToValidate="txtEmail"
            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
            ErrorMessage="Invalid email format" CssClass="text-danger small" />

        <!-- PHONE -->
        <label>Phone Number</label>
        <asp:TextBox ID="txtPhone" runat="server" Placeholder="Phone Number" />
        <asp:RequiredFieldValidator ControlToValidate="txtPhone" runat="server"
            ErrorMessage="Phone number is required" CssClass="text-danger small" />
        <asp:RegularExpressionValidator runat="server"
            ControlToValidate="txtPhone"
            ValidationExpression="^[0-9]{10}$"
            ErrorMessage="Enter a valid 10-digit phone number" CssClass="text-danger small" />

        <!-- PASSWORD -->
        <label>Password</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password" />
        <asp:RequiredFieldValidator ControlToValidate="txtPassword" runat="server"
            ErrorMessage="Password is required" CssClass="text-danger small" />

        <!-- CONFIRM PASSWORD -->
        <label>Confirm Password</label>
        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"
            Placeholder="Confirm Password" />
        <asp:CompareValidator runat="server"
            ControlToValidate="txtConfirmPassword"
            ControlToCompare="txtPassword"
            ErrorMessage="Passwords do not match" CssClass="text-danger small" />

        <asp:Button ID="BtnRegister" runat="server" Text="Register"
            CssClass="reg-btn" OnClick="BtnRegister_Click" />

        <asp:Label ID="LblMessage" runat="server" ForeColor="Red" />

    </div>
</div>

</asp:Content>
