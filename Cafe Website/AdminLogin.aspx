<%@ Page Title="Admin Login" Language="C#" MasterPageFile="~/Master.master" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="AdminLogin" %>

<asp:Content ID="AdminLoginContent" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .admin-wrapper {
        width:100%;
        display:flex;
        justify-content:center;
        align-items:center;
        padding:60px 20px;
        background:#f4f4f4;
    }

    .admin-box {
        background:white;
        width:380px;
        padding:35px;
        border-radius:12px;
        box-shadow:0 4px 15px rgba(0,0,0,0.1);
        font-family:'Montserrat', sans-serif;
    }

    .admin-title {
        text-align:center;
        font-size:28px;
        font-weight:800;
        margin-bottom:20px;
        color:#2b1d17;
    }

    .admin-box label {
        font-weight:600;
        font-size:14px;
        margin-bottom:6px;
        display:block;
        color:#333;
    }

    .admin-input {
        width:100%;
        padding:12px;
        margin-bottom:18px;
        border:1px solid #ccc;
        border-radius:6px;
        font-size:15px;
        outline:none;
    }

    .admin-btn {
        width:100%;
        padding:12px;
        background:#2b1d17;
        border:none;
        border-radius:6px;
        font-size:16px;
        font-weight:700;
        cursor:pointer;
        color:white;
        margin-bottom:10px;
    }

    .admin-btn:hover {
        background:#1d120e;
    }

    .back-btn {
        width:100%;
        padding:12px;
        background: #444;
        border:none;
        border-radius:6px;
        font-size:16px;
        font-weight:700;
        cursor:pointer;
        color:white;
    }

    .back-btn:hover {
        background: #444;
    }
</style>

<div class="admin-wrapper">
    <div class="admin-box">

        <div class="admin-title">Admin Login</div>

        <label>Admin Username</label>
        <asp:TextBox ID="txtAdminUser" runat="server" CssClass="admin-input" Placeholder="Enter admin username" />

        <label>Admin Password</label>
        <asp:TextBox ID="txtAdminPass" runat="server" CssClass="admin-input" TextMode="Password" Placeholder="Enter admin password" />

        <!-- ADMIN LOGIN BUTTON -->
        <asp:Button ID="BtnAdminLogin" runat="server" CssClass="admin-btn" Text="Login as Admin"
            OnClick="BtnAdminLogin_Click" />

        <!-- MESSAGE LABEL -->
        <asp:Label ID="LblAdminMsg" runat="server" ForeColor="Red"></asp:Label>

        <!-- BACK TO USER LOGIN -->
        <a href="Login.aspx">
            <button type="button" class="back-btn">Back to User Login</button>
        </a>

    </div>
</div>

</asp:Content>
