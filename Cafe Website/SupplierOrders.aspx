<%@ Page Title="Supplier Orders" Language="C#" MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true" CodeBehind="SupplierOrders.aspx.cs"
    Inherits="Cafe_Website.SupplierOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
    .page-title {
        font-size: 26px;
        font-weight: 800;
        margin-bottom: 20px;
    }
    .card {
        background: #fff;
        padding: 20px;
        border-radius: 14px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }
    table {
        width:100%;
        border-collapse:collapse;
    }
    th {
        background:#f4b400;
        padding:12px;
        text-align:left;
    }
    td {
        padding:10px;
        border-bottom:1px solid #eee;
    }
    .btn {
        padding:6px 12px;
        border:none;
        border-radius:6px;
        cursor:pointer;
        font-size:13px;
    }
    .btn-update { background:#4caf50; color:white; }
    .btn-delete { background:#e53935; color:white; }
    select {
        padding:5px;
        border-radius:5px;
    }
    .create-card {
    max-width: 520px;
    margin: 0 auto 35px;
    background: #ffffff;
    padding: 30px 28px;
    border-radius: 18px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.12);
}

.create-title {
    font-size: 22px;
    font-weight: 800;
    text-align: center;
    margin-bottom: 20px;
    color: #2b1d17;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14px;
}

.form-grid .full {
    grid-column: span 2;
}

.input {
    width: 100%;
    padding: 12px 14px;
    border-radius: 10px;
    border: 1px solid #ddd;
    font-size: 14px;
}

.file-input {
    border: 1px dashed #ccc;
    padding: 10px;
    border-radius: 10px;
    background: #fafafa;
}

.btn-create {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #4caf50, #2e7d32);
    border: none;
    border-radius: 12px;
    color: #fff;
    font-weight: 700;
    font-size: 15px;
    cursor: pointer;
    margin-top: 10px;
}

.btn-create:hover {
    opacity: 0.9;
}
.form-center {
    width: 100%;
    display: flex;
    justify-content: center;
    margin: 20px 0 40px;
}

.create-card {
    width: 520px;
    background: #ffffff;
    padding: 28px;
    border-radius: 18px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.12);
}

.create-title {
    font-size: 22px;
    font-weight: 800;
    text-align: center;
    margin-bottom: 18px;
    color: #2b1d17;
}

.create-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14px;
}

.create-grid .full {
    grid-column: span 2;
}

.input {
    width: 100%;
    padding: 12px 14px;
    border-radius: 10px;
    border: 1px solid #ddd;
    font-size: 14px;
}

.file-input {
    width: 100%;
    border: 1px dashed #ccc;
    padding: 10px;
    border-radius: 10px;
    background: #fafafa;
}

.btn-create {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #4caf50, #2e7d32);
    border: none;
    border-radius: 12px;
    color: #fff;
    font-weight: 700;
    font-size: 15px;
    cursor: pointer;
}
.table-wrapper {
    width: 100%;
    margin: 0 auto 40px;
}

.table-card {
    width: 100%;
    max-width: 1100px;   /* makes table big */
    margin: 0 auto;
    background: #fff;
    padding: 20px;
    border-radius: 18px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.12);
    overflow-x: auto;
}

.table {
    width: 100%;
    border-collapse: collapse;
}

</style>

<h2 class="page-title">📦 Supplier Orders</h2>

<div class="form-center">
    <div class="create-card">
        <div class="create-title"> Create Supplier Order</div>

        <div class="create-grid">
            <asp:TextBox ID="txtSupplier" runat="server" CssClass="input full" Placeholder="Supplier Name" />
            <asp:TextBox ID="txtItem" runat="server" CssClass="input full" Placeholder="Item Name" />

            <asp:TextBox ID="txtQty" runat="server" CssClass="input" Placeholder="Quantity" TextMode="Number" />
            <asp:TextBox ID="txtAmount" runat="server" CssClass="input" Placeholder="Total Amount" />

            <asp:TextBox ID="txtOrderDate" runat="server" CssClass="input full" TextMode="Date" />

           <label>Item Image URL</label>
<asp:TextBox ID="txtImageUrl" runat="server" CssClass="input full"
    Placeholder="Paste image URL here"
    AutoPostBack="true"
    OnTextChanged="txtImageUrl_TextChanged" />

<asp:Image ID="imgPreview" runat="server"
    Width="120" Height="120"
    Style="margin-top:10px;border-radius:10px;display:block;" />


            <div class="full">
                <asp:Button ID="btnCreate" runat="server" Text="Create Order"
                    CssClass="btn-create" OnClick="btnCreate_Click" />
            </div>
        </div>
    </div>
</div>



<!-- 📋 Supplier Orders List -->
<!-- 📋 Supplier Orders List -->
<div class="table-wrapper">
    <div class="table-card">
        <asp:GridView ID="gvSupplierOrders" runat="server" AutoGenerateColumns="False"
            CssClass="table" DataKeyNames="OrderId"
            OnRowCommand="gvSupplierOrders_RowCommand">

            <Columns>
                <asp:BoundField DataField="OrderId" HeaderText="Order ID" />
                <asp:BoundField DataField="SupplierName" HeaderText="Supplier" />
                <asp:BoundField DataField="ItemName" HeaderText="Item" />
                <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Amount" />
                <asp:BoundField DataField="OrderDate" HeaderText="Date"
                    DataFormatString="{0:dd-MM-yyyy}" />

                <asp:TemplateField HeaderText="Image">
                    <ItemTemplate>
                        <asp:Image runat="server" Width="60" Height="60"
                            ImageUrl='<%# Eval("ItemImage") %>'
                            Style="border-radius:6px;" />
                    </ItemTemplate>
                </asp:TemplateField>

               <asp:TemplateField HeaderText="Status">
<ItemTemplate>
<asp:DropDownList ID="ddlStatus" runat="server"
    SelectedValue='<%# Eval("Status") %>'>
    <asp:ListItem Value="Pending">Pending</asp:ListItem>
    <asp:ListItem Value="Approved">Approved</asp:ListItem>
    <asp:ListItem Value="Delivered">Delivered</asp:ListItem>
    <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
</asp:DropDownList>
</ItemTemplate>
</asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button runat="server" Text="Update"
                            CssClass="btn btn-update"
                            CommandName="UpdateStatus"
                            CommandArgument='<%# Eval("OrderId") %>' />
                        &nbsp;
                        <asp:Button runat="server" Text="Delete"
                            CssClass="btn btn-delete"
                            CommandName="DeleteOrder"
                            CommandArgument='<%# Eval("OrderId") %>'
                            OnClientClick="return confirm('Delete this order?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

        </asp:GridView>
    </div>
</div>



</asp:Content>
