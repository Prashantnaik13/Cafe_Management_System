<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Master.master"
    AutoEventWireup="true" CodeBehind="Contact.aspx.cs"
    Inherits="Cafe_Website.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .contact-wrapper {
        max-width: 900px;
        margin: 60px auto;
        padding: 30px;
        background: #fff;
        border-radius: 14px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 30px;
        font-family: Montserrat, sans-serif;
    }

    .contact-wrapper h2 {
        grid-column: span 2;
        font-size: 32px;
        color: #2b1d17;
        margin-bottom: 10px;
    }

    .info p {
        margin: 8px 0;
        color: #555;
        font-size: 15px;
    }

    .input {
        width: 100%;
        padding: 12px;
        margin-bottom: 12px;
        border-radius: 8px;
        border: 1px solid #ddd;
        font-size: 14px;
    }

    textarea.input {
        height: 120px;
        resize: none;
    }

    .btn {
        background: #d89b46;
        color: #2b1d17;
        border: none;
        padding: 12px 22px;
        border-radius: 25px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background: #c58a36;
    }

    .msg {
        margin-top: 10px;
        font-weight: 600;
    }

    @media(max-width:768px){
        .contact-wrapper{
            grid-template-columns: 1fr;
        }
        .contact-wrapper h2{
            grid-column: span 1;
        }
    }
</style>

<div class="contact-wrapper">
    <h2>Contact Us</h2>

    <!-- Left: Info -->
    <div class="info">
        <p><strong>📍 Address:</strong> Cafe Delight,
                      Shop No. 12, 18th Road,Bandra West,
                      Mumbai-400050,Maharashtra,India</p>
        <p><strong>📞 Phone:</strong> +91 98765 43210</p>
        <p><strong>✉️ Email:</strong> cafedelight@gmail.com</p>
        <p><strong>⏰ Hours:</strong> Mon–Sun: 9 AM – 10 PM</p>
    </div>

    <!-- Right: Form -->
    <div>
        <asp:TextBox ID="txtName" CssClass="input" runat="server" placeholder="Your Name" />
        <asp:TextBox ID="txtEmail" CssClass="input" runat="server" placeholder="Your Email" />
        <asp:TextBox ID="txtPhone" CssClass="input" runat="server" placeholder="Phone Number" />
        <asp:TextBox ID="txtMessage" CssClass="input" TextMode="MultiLine" runat="server" placeholder="Your Message" />

        <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="btn" OnClick="btnSend_Click" />
        <asp:Label ID="lblMsg" runat="server" CssClass="msg" />
    </div>
</div>

</asp:Content>
