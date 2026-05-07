using System;
using System.Web.UI;

public partial class AdminLogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void BtnAdminLogin_Click(object sender, EventArgs e)
    {
        string adminUser = txtAdminUser.Text.Trim();
        string adminPass = txtAdminPass.Text.Trim();

        // You can change these values
        string correctUser = "admin";
        string correctPass = "1234";

        if (adminUser == correctUser && adminPass == correctPass)
        {
            // Show popup message
            ScriptManager.RegisterStartupScript(this, this.GetType(), "popup",
                "alert('Admin logged in successfully!');", true);

            // Store session
            Session["admin"] = adminUser;

            // Redirect after login
            Response.Redirect("AdminDashboard.aspx");
        }
        else
        {
            LblAdminMsg.Text = "Invalid admin username or password!";
        }
    }
}
