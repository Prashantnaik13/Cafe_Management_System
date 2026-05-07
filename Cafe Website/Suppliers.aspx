<%@ Page Title="Supplier Management" Language="C#" MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true" CodeBehind="Suppliers.aspx.cs"
    Inherits="Cafe_Website.SupplierManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
.page-title {
    font-size: 28px;
    font-weight: 800;
    margin-bottom: 25px;
}

/* Center content cards */
.card {
    background: #fff;
    padding: 25px 30px;
    border-radius: 14px;
    margin: 0 auto 30px auto;   /* 👈 centers horizontally */
    box-shadow: 0 6px 18px rgba(0,0,0,0.08);
    max-width: 900px;          /* 👈 keeps it nicely sized */
    width: 100%;
}


.card h3 {
    margin-bottom: 18px;
    font-size: 20px;
    color: #2b1d17;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 18px;
    margin-bottom: 15px;
}

label {
    font-weight: 600;
    margin-bottom: 6px;
    display: block;
}

.input {
    width: 100%;
    padding: 11px 12px;
    border-radius: 8px;
    border: 1px solid #ddd;
    font-size: 14px;
}

.input:focus {
    outline: none;
    border-color: #f4b400;
    box-shadow: 0 0 0 2px rgba(244,180,0,0.2);
}

.btn {
    margin-top: 18px;
    background: linear-gradient(135deg, #f4b400, #f39c12);
    color: #2b1d17;
    border: none;
    padding: 12px 26px;
    border-radius: 10px;
    font-weight: 700;
    cursor: pointer;
}

.btn:hover {
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
}

.table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 10px;
}

.table th {
    background: #f4b400;
    color: #2b1d17;
    padding: 10px;
}

.table td {
    padding: 10px;
    border-bottom: 1px solid #eee;
}

.table tr:hover {
    background: #fff8e1;
}

.table a {
    color: #f39c12;
    font-weight: 600;
    text-decoration: none;
}
/* Action buttons */
.action-btn {
    padding: 5px 12px;
    border-radius: 6px;
    font-size: 13px;
    font-weight: 600;
    text-decoration: none !important;
    margin-right: 6px;
    display: inline-block;
}

/* Edit = blue */
.edit-btn {
    background: #3498db;
    color: #fff !important;
}

.edit-btn:hover {
    background: #2c80b4;
}

/* Delete = red */
.delete-btn {
    background: #e74c3c;
    color: #fff !important;
}

.delete-btn:hover {
    background: #c0392b;
}

</style>

<h2 class="page-title">Manage Suppliers</h2>


<div class="card">
    <h3>Add / Edit Supplier</h3>

    <asp:HiddenField ID="hfSupplierId" runat="server" />

    <div class="form-grid">
        <div>
            <label>Supplier Name</label>
            <asp:TextBox ID="txtName" CssClass="input" runat="server" />
        </div>
        <div>
            <label>Contact Person</label>
            <asp:TextBox ID="txtContact" CssClass="input" runat="server" />
        </div>

        <div>
            <label>Phone</label>
            <asp:TextBox ID="txtPhone" CssClass="input" runat="server" />
        </div>
        <div>
            <label>Email</label>
            <asp:TextBox ID="txtEmail" CssClass="input" runat="server" />
        </div>

        <div>
            <label>City</label>
            <asp:TextBox ID="txtCity" CssClass="input" runat="server" />
        </div>
        <div>
            <label>State</label>
            <asp:TextBox ID="txtState" CssClass="input" runat="server" />
        </div>

        <div>
            <label>GST Number</label>
            <asp:TextBox ID="txtGST" CssClass="input" runat="server" />
        </div>
        <div>
            <label>Status</label>
            <asp:DropDownList ID="ddlStatus" CssClass="input" runat="server">
                <asp:ListItem>Active</asp:ListItem>
                <asp:ListItem>Inactive</asp:ListItem>
            </asp:DropDownList>
        </div>
    </div>

    <div>
        <label>Address</label>
        <asp:TextBox ID="txtAddress" CssClass="input" TextMode="MultiLine" Rows="3" runat="server" />
    </div>

    <asp:Button ID="btnSave" runat="server" Text="Save Supplier"
        CssClass="btn" OnClick="btnSave_Click" />
</div>

<div class="card">
    <h3>Supplier List</h3>

    <asp:GridView ID="gvSuppliers" runat="server" AutoGenerateColumns="False"
        CssClass="table" DataKeyNames="SupplierId"
        OnRowCommand="gvSuppliers_RowCommand">
        <Columns>
            <asp:BoundField DataField="SupplierId" HeaderText="ID" />
            <asp:BoundField DataField="SupplierName" HeaderText="Name" />
            <asp:BoundField DataField="ContactPerson" HeaderText="Contact" />
            <asp:BoundField DataField="Phone" HeaderText="Phone" />
            <asp:BoundField DataField="City" HeaderText="City" />
            <asp:BoundField DataField="GSTNumber" HeaderText="GST" />
            <asp:BoundField DataField="Status" HeaderText="Status" />

           <asp:TemplateField HeaderText="Actions">
    <ItemTemplate>
        <asp:LinkButton ID="lnkEdit" runat="server" Text="Edit"
            CssClass="action-btn edit-btn"
            CommandName="EditRow"
            CommandArgument='<%# Eval("SupplierId") %>' />

        <asp:LinkButton ID="lnkDelete" runat="server" Text="Delete"
            CssClass="action-btn delete-btn"
            CommandName="DeleteRow"
            OnClientClick="return confirm('Delete this supplier?');"
            CommandArgument='<%# Eval("SupplierId") %>' />
    </ItemTemplate>
</asp:TemplateField>

        </Columns>
    </asp:GridView>
</div>

</asp:Content>
