<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Master.master" AutoEventWireup="true"
    CodeBehind="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>

<asp:Content ID="ForgotPasswordContent" ContentPlaceHolderID="MainContent" runat="server">

<style>
.fp-wrapper{
width:100%;
display:flex;
justify-content:center;
align-items:center;
padding:60px 20px;
background:#f4f4f4;
}

.fp-box{
background:white;
width:380px;
padding:35px;
border-radius:12px;
box-shadow:0 4px 15px rgba(0,0,0,0.1);
}

.fp-title{
text-align:center;
font-size:26px;
font-weight:800;
margin-bottom:20px;
}

.fp-box input{
width:100%;
padding:12px;
margin-bottom:18px;
border:1px solid #ccc;
border-radius:6px;
}

.fp-btn{
width:100%;
padding:12px;
background:#f1b800;
border:none;
border-radius:6px;
font-size:16px;
font-weight:700;
cursor:pointer;
}

.back-login{
text-align:center;
margin-top:10px;
}
</style>

<div class="fp-wrapper">
<div class="fp-box">

<div class="fp-title">Forgot Password</div>

<label>Enter your registered email</label>
<asp:TextBox ID="txtEmail" runat="server" placeholder="Enter your email"></asp:TextBox>

<asp:Button ID="BtnReset" runat="server" Text="Reset Password"
CssClass="fp-btn" OnClick="BtnReset_Click" />

<div class="back-login">
<a href="Login.aspx">← Back to Login</a>
</div>

<br />

<asp:Label ID="LblMessage" runat="server"></asp:Label>

</div>
</div>

</asp:Content>