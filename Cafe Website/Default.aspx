<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Master.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Cafe_Website._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- HERO SECTION -->
    <div style="
        width:100%;
        height:650px;
        background:#7f7b7b;
        display:flex;
        flex-direction:column;
        justify-content:center;
        align-items:center;
        color:white;
        text-align:center;
        padding:20px;">
        
        <div style="
            background:#d49a45;
            padding:10px 25px;
            border-radius:25px;
            font-weight:600;
            font-size:20px;
            margin-bottom:20px;">
            Now Open
        </div>

        <h1 style="font-size:60px; margin:0; font-family:'Playfair Display', serif;">
            Experience the
        </h1>

        <h1 style="font-size:60px; margin:0; font-family:'Playfair Display', serif;">
            Heart of Our Cafe
        </h1>

        <p style="font-size:20px; max-width:800px; margin-top:20px;">
            Step into a cozy atmosphere where every cup tells a story. 
            Join us for unique brews and delightful treats that make every visit special.
        </p>

        <!-- Buttons -->
        <div style="margin-top:30px; display:flex; gap:20px;">

            <a href="Visit.aspx" style="
                text-decoration:none;
                background:#d49a45;
                padding:12px 25px;
                border-radius:8px;
                color:black;
                font-weight:700;">
                Visit
            </a>

            <a href="Menu.aspx" style="
                text-decoration:none;
                border:2px solid white;
                padding:12px 25px;
                border-radius:8px;
                color:white;
                font-weight:700;">
                Menu
            </a>

        </div>
    </div>

</asp:Content>
