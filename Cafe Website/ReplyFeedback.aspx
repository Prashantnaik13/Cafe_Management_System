<%@ Page Title="Reply Feedback" Language="C#" MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true" CodeBehind="ReplyFeedback.aspx.cs"
    Inherits="Cafe_Website.ReplyFeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
.card {
    background:#fff;
    padding:25px;
    border-radius:14px;
    box-shadow:0 4px 15px rgba(0,0,0,0.08);
    max-width:700px;
}
.input, textarea {
    width:100%;
    padding:10px;
    border:1px solid #ddd;
    border-radius:8px;
    margin-bottom:12px;
}
.btn {
    padding:10px 16px;
    border:none;
    border-radius:8px;
    background:#f4b400;
    color:#2b1d17;
    font-weight:600;
}
</style>

<h2>Reply to Feedback</h2>

<div class="card">
    <asp:HiddenField ID="hfId" runat="server" />

    <label>Name</label>
    <asp:TextBox ID="txtName" runat="server" CssClass="input" ReadOnly="true" />

    <label>Email</label>
    <asp:TextBox ID="txtEmail" runat="server" CssClass="input" ReadOnly="true" />

    <label>Message</label>
    <asp:TextBox ID="txtMessage" runat="server" CssClass="input"
        TextMode="MultiLine" Rows="4" ReadOnly="true" />

    <label>Your Reply</label>
    <asp:TextBox ID="txtReply" runat="server" CssClass="input"
        TextMode="MultiLine" Rows="4" />

    <asp:Button ID="btnReply" runat="server" Text="Send Reply"
        CssClass="btn" OnClick="btnReply_Click" />
</div>

</asp:Content>
