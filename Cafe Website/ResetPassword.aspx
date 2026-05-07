<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ResetPassword.aspx.cs" Inherits="ResetPassword" %>

<form runat="server">

<h2>Reset Password</h2>

<asp:TextBox ID="txtPassword" runat="server" placeholder="New Password" TextMode="Password"></asp:TextBox>

<br /><br />

<asp:Button ID="BtnSave" runat="server" Text="Update Password" OnClick="BtnSave_Click"/>

<br /><br />

<asp:Label ID="LblMsg" runat="server"></asp:Label>

</form>