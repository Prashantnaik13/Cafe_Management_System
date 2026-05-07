using MySql.Data.MySqlClient;
using System;
using System.Security.Cryptography;
using System.Text;

public partial class ResetPassword : System.Web.UI.Page
{
    string conStr = "server=localhost;uid=root;pwd=1234;database=Cafe_Website;";

    protected void BtnSave_Click(object sender, EventArgs e)
    {
        string token = Request.QueryString["token"];
        string newPassword = txtPassword.Text.Trim();

        // HASH PASSWORD (same as Login.aspx)
        using (SHA256 sha = SHA256.Create())
        {
            byte[] hash = sha.ComputeHash(Encoding.UTF8.GetBytes(newPassword));
            newPassword = Convert.ToBase64String(hash);
        }

        try
        {
            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                con.Open();

                // Get user email using token
                string email = "";

                string getUserQuery = @"SELECT u.email 
                                        FROM users u 
                                        JOIN password_resets p 
                                        ON u.user_id = p.user_id 
                                        WHERE p.token=@token AND p.used=0";

                MySqlCommand cmd = new MySqlCommand(getUserQuery, con);
                cmd.Parameters.AddWithValue("@token", token);

                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    email = result.ToString();

                    // Update password
                    MySqlCommand update = new MySqlCommand(
                    "UPDATE users SET password=@Password WHERE email=@Email", con);

                    update.Parameters.AddWithValue("@Password", newPassword);
                    update.Parameters.AddWithValue("@Email", email);

                    update.ExecuteNonQuery();

                    // Mark token as used
                    MySqlCommand markUsed = new MySqlCommand(
                    "UPDATE password_resets SET used=1 WHERE token=@token", con);

                    markUsed.Parameters.AddWithValue("@token", token);
                    markUsed.ExecuteNonQuery();

                    LblMsg.Text = "Password updated successfully! Redirecting to login...";
                    Response.AddHeader("REFRESH", "2;URL=Login.aspx");
                }
                else
                {
                    LblMsg.Text = "Invalid or expired reset link.";
                }
            }
        }
        catch (Exception ex)
        {
            LblMsg.Text = ex.Message;
        }
    }
}