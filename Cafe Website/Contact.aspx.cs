using MySql.Data.MySqlClient;
using System;
using System.Configuration;

namespace Cafe_Website
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void btnSend_Click(object sender, EventArgs e)
        {
            string cs = "server=localhost;user=root;password=1234;database=cafe_website;";

            using (MySqlConnection con = new MySqlConnection(cs))
            {
                string q = @"INSERT INTO contact_messages(name,email,phone,message,created_at)
                     VALUES(@n,@e,@p,@m,NOW())";

                MySqlCommand cmd = new MySqlCommand(q, con);
                cmd.Parameters.AddWithValue("@n", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@e", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@p", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@m", txtMessage.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "✅ Thank you! Your message has been sent.";
            lblMsg.ForeColor = System.Drawing.Color.Green;
        }

    }
}
