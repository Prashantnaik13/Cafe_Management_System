<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Menu.aspx.cs"
    Inherits="Cafe_Website.Menu"
    MasterPageFile="~/Master.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .menu-container { padding:40px; }
    .category-buttons button { margin:5px; padding:10px 25px; background:#c29562; color:#fff; border:none; border-radius:5px; }
    .menu-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:25px; margin-top:30px; }
    .item-actions { margin-top:10px; display:flex; justify-content:center; gap:8px; }
    .btn { padding:8px 12px; border-radius:6px; border:none; cursor:pointer; }
    .btn-cart { background:#2b1d17; color:#fff; }
    .btn-buy { background:#c23b2b; color:#fff; }
    /* ==========================
   MENU CARD (NEW)
========================== */

.menu-card {
    background: #fff;
    border-radius: 16px;
    padding: 18px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
    text-align: center;
}

.menu-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 18px 35px rgba(0,0,0,0.12);
}

.menu-card img {
    width: 100%;
    height: 180px;
    object-fit: cover;
    border-radius: 12px;
}

.menu-card .price {
    font-size: 16px;
    font-weight: 700;
    margin: 10px 0;
}
/* ==========================
   CATEGORY BUTTONS (MODERN)
========================== */

.category-buttons {
    margin-top: 20px;
}

.cat-btn {
    background: transparent;
    color: #2b1d17;
    border: 2px solid #c29562;
    padding: 8px 18px;
    margin-right: 10px;
    border-radius: 999px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
}

.cat-btn:hover {
    background: #c29562;
    color: #fff;
    transform: translateY(-2px);
    box-shadow: 0 6px 15px rgba(194,149,98,0.4);
}

/* active look (optional default) */
.cat-btn:focus {
    background: #2b1d17;
    color: #fff;
    outline: none;
    border-color: #2b1d17;
}


</style>

<div class="menu-container">
    <h1>Our Menu</h1>

   <div class="category-buttons">
    <asp:Button runat="server" Text="All" CssClass="cat-btn" OnClick="ShowAll" />
    <asp:Button runat="server" Text="Coffee" CssClass="cat-btn" OnClick="ShowCoffee" />
    <asp:Button runat="server" Text="Pastries" CssClass="cat-btn" OnClick="ShowPastries" />
    <asp:Button runat="server" Text="Drinks" CssClass="cat-btn" OnClick="ShowDrinks" />
    <asp:Button runat="server" Text="Snacks" CssClass="cat-btn" OnClick="ShowSnacks" />
        <asp:Label 
    ID="lblNoItems" 
    runat="server" 
    Text="No items found 😔"
    Visible="false"
    CssClass="no-items">
</asp:Label>

    </div>


    <div class="menu-grid">
       <asp:Repeater ID="MenuRepeater" runat="server"
    OnItemCommand="MenuRepeater_ItemCommand">

    <ItemTemplate>
    <div class="menu-card">
        <img src='<%# Eval("image_url") %>' />

        <h3><%# Eval("name") %></h3>

        <div class="price">₹ <%# Eval("price") %></div>

        <asp:TextBox 
            ID="txtQty" 
            runat="server" 
            Text="1" 
            Width="50" />

        <div class="item-actions">
            <asp:Button ID="btnAdd" runat="server"
                CssClass="btn btn-cart"
                Text="Add To Cart"
                CommandName="AddToCart"
                CommandArgument='<%# Eval("id") + "|" + Eval("name") + "|" + Eval("price") + "|" + Eval("image_url") %>' />

            <asp:Button ID="btnBuy" runat="server"
                CssClass="btn btn-buy"
                Text="Buy Now"
                CommandName="BuyNow"
                CommandArgument='<%# Eval("id") + "|" + Eval("name") + "|" + Eval("price") + "|" + Eval("image_url") %>' />
        </div>
    </div>
</ItemTemplate>

</asp:Repeater>

    </div>
</div>

</asp:Content>
