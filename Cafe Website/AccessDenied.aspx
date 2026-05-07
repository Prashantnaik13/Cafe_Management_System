<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AccessDenied.aspx.cs"
    Inherits="Cafe_Website.AccessDenied" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Access Denied</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #2b1d17, #4b2e22);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .box {
            background: #ffffff;
            width: 380px;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.35);
            text-align: center;
        }

        .icon {
            font-size: 48px;
            color: #d32f2f;
            margin-bottom: 10px;
        }

        h1 {
            margin: 10px 0;
            color: #2b1d17;
        }

        p {
            color: #555;
            margin-bottom: 20px;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-top: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .btn {
            margin-top: 18px;
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #2b1d17, #4b2e22);
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: 600;
            cursor: pointer;
            font-size: 15px;
        }

        .btn:hover {
            background: linear-gradient(135deg, #4b2e22, #2b1d17);
        }

        .error {
            color: red;
            margin-top: 12px;
            font-size: 14px;
        }

        .back {
            margin-top: 20px;
            display: block;
            color: #2b1d17;
            font-size: 14px;
            text-decoration: none;
            font-weight: 500;
        }

        .back:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>
    <form runat="server">
        <div class="box">

            <div class="icon">🚫</div>

            <h1>Access Denied</h1>
            <p>Only the <b>Owner</b> can access this page.</p>

            <asp:TextBox ID="txtUser" runat="server" placeholder="Owner Username" />
            <asp:TextBox ID="txtPass" runat="server"
                TextMode="Password" placeholder="Owner Password" />

            <asp:Button ID="btnLogin" runat="server"
                Text="Login as Owner"
                CssClass="btn"
                OnClick="btnLogin_Click" />

            <asp:Label ID="lblMsg" runat="server" CssClass="error" />

            <a href="AdminDashboard.aspx" class="back">← Back to Admin Dashboard</a>

        </div>
    </form>
</body>
</html>
