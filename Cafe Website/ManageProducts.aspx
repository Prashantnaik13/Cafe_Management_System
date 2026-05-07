<%@ Page Title="Manage Products" Language="C#"
    MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true"
    CodeBehind="ManageProducts.aspx.cs"
    Inherits="ManageProducts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
    .page-title {
        font-size: 28px;
        font-weight: 800;
        margin-bottom: 25px;
    }
    .card {
        background: #fff;
        padding: 25px;
        border-radius: 14px;
        margin-bottom: 30px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        width: 100%;
    }
    .form-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 18px;
        margin-bottom: 20px;
    }
    label { font-weight: 600; margin-bottom: 6px; display:block; }
    .input {
        width: 100%;
        padding: 10px 12px;
        border-radius: 8px;
        border: 1px solid #ccc;
    }
    .btn-save {
        background: #f1b800;
        border: none;
        padding: 12px 28px;
        border-radius: 10px;
        font-weight: 700;
        cursor: pointer;
    }
    .table { width:100%; border-collapse:collapse; }
    .table th { background:#f1b800; padding:12px; }
    .table td { padding:12px; border-bottom:1px solid #eee; }
    .btn-edit {
        background:#17a2b8; color:#fff; border:none;
        padding:6px 12px; border-radius:6px; cursor:pointer;
    }
    .btn-delete {
        background:#dc3545; color:#fff; border:none;
        padding:6px 12px; border-radius:6px; cursor:pointer;
    }
</style>

<h2 class="page-title">📋 Manage Products</h2>

<asp:HiddenField ID="hfId" runat="server" />

<!-- ===== FORM ===== -->
<div class="card">
    <h3>Add / Edit Product</h3>

    <div class="form-grid">
        <div>
            <label>Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="input" />
        </div>

        <div>
            <label>Price</label>
            <asp:TextBox ID="txtPrice" runat="server" CssClass="input" />
        </div>

        <div>
            <label>Category</label>
            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="input">
                <asp:ListItem>Coffee</asp:ListItem>
                <asp:ListItem>Pastries</asp:ListItem>
                <asp:ListItem>Drinks</asp:ListItem>
                <asp:ListItem>Snacks</asp:ListItem>
            </asp:DropDownList>
        </div>

        <div>
            <label>Image URL</label>
            <asp:TextBox ID="txtImage" runat="server" CssClass="input" />
        </div>

        <div style="grid-column:1 / -1;">
            <label>Description</label>
            <asp:TextBox ID="txtDesc" runat="server"
                CssClass="input" TextMode="MultiLine" Rows="3" />
        </div>
    </div>

    <asp:Button runat="server" Text="💾 Save Product"
        CssClass="btn-save" OnClick="Save_Click" />
</div>

<!-- ===== TABLE ===== -->
<div class="card">
    <h3>Product List</h3>

    <asp:GridView ID="GridProducts" runat="server"
        AutoGenerateColumns="False"
        DataKeyNames="id"
        CssClass="table"
        OnRowCommand="GridProducts_RowCommand">

        <Columns>
            <asp:BoundField DataField="id" HeaderText="ID" />
            <asp:BoundField DataField="name" HeaderText="Name" />
            <asp:BoundField DataField="price" HeaderText="Price" />
            <asp:BoundField DataField="category" HeaderText="Category" />

            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:Button runat="server" Text="Edit"
                        CssClass="btn-edit"
                        CommandName="EditRow"
                        CommandArgument='<%# Eval("id") %>' />

                    &nbsp;

                    <asp:Button runat="server" Text="Delete"
                        CssClass="btn-delete"
                        CommandName="DeleteRow"
                        CommandArgument='<%# Eval("id") %>'
                        OnClientClick="return confirm('Delete this product?');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</div>

</asp:Content>

