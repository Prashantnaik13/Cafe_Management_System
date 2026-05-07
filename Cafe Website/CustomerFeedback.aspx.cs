using MySql.Data.MySqlClient;
using System;

namespace Cafe_Website
{
    public partial class CustomerFeedback : System.Web.UI.Page
    {
        string cs = "server=localhost;user=root;password=1234;database=cafe_website;";

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                string q = @"INSERT INTO feedback(name,email,message,rating,status)
                             VALUES(@n,@e,@m,@r,'New')";
                MySqlCommand cmd = new MySqlCommand(q, con);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@m", txtMsg.Text);
                cmd.Parameters.AddWithValue("@r", rbRating.SelectedValue);

                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "Thank you for your feedback!";
            lblMsg.ForeColor = System.Drawing.Color.Green;

            txtName.Text = txtEmail.Text = txtMsg.Text = "";
        }
        protected void btnContinue_Click(object sender, EventArgs e)
        {
            Response.Redirect("Menu.aspx"); // or Home.aspx
        }

    }
}
