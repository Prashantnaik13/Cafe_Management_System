using MySql.Data.MySqlClient;
using System;
using System.Security.Cryptography;
using System.Text;

public partial class Registration : System.Web.UI.Page
{
    // Your MySQL Connection String
    string conStr = "server=localhost;uid=root;pwd=1234;database=Cafe_Website;";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["RegSuccess"] != null)
        {
            LblMessage.ForeColor = System.Drawing.Color.Green;
            LblMessage.Text = Session["RegSuccess"].ToString();
            Session.Remove("RegSuccess");
        }
    }


    protected void BtnRegister_Click(object sender, EventArgs e)
    {
        string fullname = txtFullName.Text.Trim();
        string username = txtUsername.Text.Trim();
        string email = txtEmail.Text.Trim();
        string phone = txtPhone.Text.Trim();
        string password = txtPassword.Text.Trim();

        //using (SHA256 sha = SHA256.Create())
        //{
        //    byte[] hash = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
        //    password = Convert.ToBase64String(hash);
        //}


        try
        {
            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                con.Open();

                // 1️⃣ Check if Username or Email already exists
                string checkQuery = "SELECT COUNT(*) FROM users WHERE username=@username OR email=@email";
                MySqlCommand checkCmd = new MySqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@username", username);
                checkCmd.Parameters.AddWithValue("@email", email);

                int exists = Convert.ToInt32(checkCmd.ExecuteScalar());

                if (exists > 0)
                {
                    LblMessage.Text = "Username or Email already exists!";
                    return;
                }

                // 2️⃣ Insert User
                string query = @"INSERT INTO users (fullname, username, email, phone, password)
                                 VALUES (@fullname, @username, @email, @phone, @password)";

                MySqlCommand cmd = new MySqlCommand(query, con);

                cmd.Parameters.AddWithValue("@fullname", fullname);
                cmd.Parameters.AddWithValue("@username", username);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@phone", phone);
                cmd.Parameters.AddWithValue("@password", password);

                int i = cmd.ExecuteNonQuery();

                if (i > 0)
                {
                    // Optional: show message for a moment using Session
                    Session["RegSuccess"] = "Registration Successful! Please login.";

                    // Redirect to Login Page
                    Response.Redirect("Login.aspx");
                }

                else
                {
                    LblMessage.Text = "Error during registration!";
                }
            }
        }
        catch (Exception ex)
        {
            LblMessage.Text = ex.Message;
        }
    }
}
