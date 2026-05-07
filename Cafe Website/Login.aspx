<%@ Page Title="Login" Language="C#" MasterPageFile="~/Master.master" 
    AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
        .login-wrapper {
            width: 100%;
            padding: 60px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #f2f2f2;
            font-family: 'Montserrat', sans-serif;
        }

        .login-box {
            background: white;
            width: 380px;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .login-title {
            text-align: center;
            font-size: 26px;
            font-weight: 800;
            margin-bottom: 20px;
            color: #2b1d17;
        }

        .input {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .login-btn, .admin-btn {
            width: 100%;
            padding: 12px;
            margin-top: 10px;
            border: none;
            border-radius: 8px;
            background: #2b1d17;
            color: white;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
        }

        .admin-btn {
            background: #444;
        }

        .extra-links {
            text-align: center;
            margin-top: 15px;
        }

        .extra-links a {
            color: #2b1d17;
            font-weight: 600;
        }
</style>

<div class="login-wrapper">
    <div class="login-box">

        <div class="login-title">Login to Cafe Delight</div>

        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="input" Placeholder="Enter your email"></asp:TextBox>

        <label>Password</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input" Placeholder="Enter your password"></asp:TextBox>

        <!-- USER LOGIN BUTTON -->
        <asp:Button ID="BtnUserLogin" runat="server" CssClass="login-btn" Text="Login" OnClick="BtnUserLogin_Click" />

        <!-- ADMIN LOGIN BUTTON -->
        <asp:Button ID="BtnAdminLogin" runat="server" CssClass="admin-btn" Text="Admin Login" OnClick="BtnAdminLogin_Click" />

        <!-- MESSAGE LABEL -->
        <asp:Label ID="LblMessage" runat="server" ForeColor="Red" />

        <div class="extra-links">
            <p>Don't have an account? <a href="Registration.aspx">Register</a></p>
            <p><a href="ForgotPassword.aspx">Forgot Password?</a></p>
        </div>

    </div>
</div>

</asp:Content>
