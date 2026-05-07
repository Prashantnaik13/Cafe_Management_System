using MySql.Data.MySqlClient;
using System;
using System.Security.Cryptography;
using System.Text;

public partial class Login : System.Web.UI.Page
{
    // Replace with your DB info
    string conStr = "server=localhost;uid=root;pwd=1234;database=Cafe_Website;";

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    // USER LOGIN
    protected void BtnUserLogin_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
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

                string query = "SELECT user_id, Email FROM users WHERE email=@email AND password=@pass";


                MySqlCommand cmd = new MySqlCommand(query, con);

                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@pass", password);

                MySqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read()) // ✅ Use Read()
                {
                    int userId = Convert.ToInt32(dr["user_id"]);


                    // ✅ SET SESSION (THIS IS THE IMPORTANT PART)
                    Session["UserID"] = userId;
                    Session["Username"] = dr["Email"].ToString();

                    // 🔁 RETURN TO PREVIOUS PAGE
                    string returnUrl = Request.QueryString["returnUrl"];

                    if (!string.IsNullOrEmpty(returnUrl))
                    {
                        Response.Redirect(returnUrl + ".aspx");
                    }
                    else
                    {
                        Response.Redirect("Home.aspx");
                    }
                }

                else
                {
                    LblMessage.Text = "Invalid email or password!";
                }
                }
            } 
        catch (Exception ex)
        {
            LblMessage.Text = ex.Message;
        }
    }


    // ADMIN LOGIN BUTTON
    protected void BtnAdminLogin_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminLogin.aspx");
    }
}
