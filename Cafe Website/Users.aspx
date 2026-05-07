<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Users.aspx.cs"
    Inherits="Cafe_Website.ManageUsers"
    MasterPageFile="~/AdminMaster.master" %>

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
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
}

    .users-title {
        font-size: 26px;
        font-weight: 700;
        margin-bottom: 40px;
        display: flex;
        align-items: center;
        gap: 17px;
    }

    .users-table {
        width: 100%;
        border-collapse: collapse;
        background: #fff;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    .users-table th {
        background: #f1b800;
        padding: 14px;
        font-weight: 700;
        border-bottom: 1px solid #ddd;
        text-align: left;
    }

    .users-table td {
        padding: 14px;
        border-bottom: 1px solid #eee;
    }

    .action-btn {
        padding: 6px 14px;
        border-radius: 6px;
        border: none;
        cursor: pointer;
        font-size: 13px;
        margin-right: 6px;
    }

    .btn-delete {
        background: #dc3545;
        color: #fff;
    }
</style>

<div class="users-title">
    👥 Manage Users
</div>

<asp:GridView
    ID="UsersGrid"
    runat="server"
    AutoGenerateColumns="False"
    CssClass="users-table"
    GridLines="None"
    OnRowCommand="UsersGrid_RowCommand">

    <Columns>

        <asp:BoundField DataField="user_id" HeaderText="User ID" />
        <asp:BoundField DataField="fullname" HeaderText="Full Name" />
        <asp:BoundField DataField="username" HeaderText="Username" />
        <asp:BoundField DataField="email" HeaderText="Email" />
        <asp:BoundField DataField="phone" HeaderText="Phone" />
        <asp:BoundField DataField="created_at" HeaderText="Created At" />

        <asp:TemplateField HeaderText="Actions">
            <ItemTemplate>
                <asp:Button
                    runat="server"
                    Text="Delete"
                    CommandName="DeleteUser"
                    CommandArgument='<%# Eval("user_id") %>'
                    CssClass="action-btn btn-delete"
                    CausesValidation="false"
                    OnClientClick="return confirm('Are you sure you want to delete this user?');" />
            </ItemTemplate>
        </asp:TemplateField>

    </Columns>

</asp:GridView>

</asp:Content>
