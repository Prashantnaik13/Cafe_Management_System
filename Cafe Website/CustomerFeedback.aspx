<%@ Page Title="Feedback" Language="C#" MasterPageFile="~/Master.master"
    AutoEventWireup="true"
    CodeBehind="CustomerFeedback.aspx.cs"
    Inherits="Cafe_Website.CustomerFeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
.card {
    background:#fff;
    padding:30px;
    width:420px;
    margin:40px auto;
    border-radius:14px;
    box-shadow:0 8px 20px rgba(0,0,0,0.12);
}
h2 { text-align:center; margin-bottom:20px; }
.input {
    width:100%;
    padding:12px;
    margin-bottom:12px;
    border:1px solid #ddd;
    border-radius:8px;
}
.btn {
    width:100%;
    background:#f4b400;
    border:none;
    padding:12px;
    font-weight:600;
    border-radius:8px;
    cursor:pointer;
}
.rating {
    text-align:center;
    margin:18px 0;
}
.rating-list {
    display:inline-flex;
    flex-direction:row-reverse;
}
.rating-list input[type="radio"] { display:none; }
.rating-list label {
    font-size:30px;
    color:#ccc;
    margin:0 8px;
    cursor:pointer;
}
.rating-list input[type="radio"]:checked ~ label,
.rating-list label:hover,
.rating-list label:hover ~ label {
    color:#f4b400;
}
.btn-continue {
    width:100%;
    margin-top:10px;
    background:#2b1d17;
    color:#fff;
    border:none;
    padding:12px;
    font-weight:600;
    border-radius:8px;
    cursor:pointer;
}
</style>

<div class="card">
    <h2>Give Your Feedback</h2>

    <asp:TextBox ID="txtName" runat="server" CssClass="input" placeholder="Your Name" />
    <asp:TextBox ID="txtEmail" runat="server" CssClass="input" placeholder="Email" />
    <asp:TextBox ID="txtMsg" runat="server" CssClass="input"
        TextMode="MultiLine" Rows="4" placeholder="Your message" />

    <div class="rating">
        <asp:RadioButtonList ID="rbRating" runat="server"
            RepeatDirection="Horizontal"
            RepeatLayout="Flow"
            CssClass="rating-list">
            <asp:ListItem Value="5">★</asp:ListItem>
            <asp:ListItem Value="4">★</asp:ListItem>
            <asp:ListItem Value="3">★</asp:ListItem>
            <asp:ListItem Value="2">★</asp:ListItem>
            <asp:ListItem Value="1">★</asp:ListItem>
        </asp:RadioButtonList>
    </div>

    <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback"
        CssClass="btn" OnClick="btnSubmit_Click" />

    <asp:Button ID="btnContinue" runat="server"
        Text="Continue Shopping"
        CssClass="btn-continue"
        OnClick="btnContinue_Click" />

    <asp:Label ID="lblMsg" runat="server" />
</div>

</asp:Content>
