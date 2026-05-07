using MySql.Data.MySqlClient;
using System;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;

public partial class ForgotPassword : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    string conn = "server=localhost;user id=root;password=1234;database=cafe_website;";

    protected void BtnReset_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();

        if (email == "")
        {
            LblMessage.Text = "Enter email.";
            return;
        }

        string token = Guid.NewGuid().ToString();

        using (MySqlConnection con = new MySqlConnection(conn))
        {
            con.Open();

            // get user id
            // get user id
            MySqlCommand getUser = new MySqlCommand("SELECT user_id FROM users WHERE email=@Email", con);
            getUser.Parameters.AddWithValue("@Email", email);

            int userId = Convert.ToInt32(getUser.ExecuteScalar());

            // insert reset token
            MySqlCommand cmd = new MySqlCommand(
            "INSERT INTO password_resets (user_id, token, expires_at) VALUES (@UserId, @Token, @Expiry)", con);

            cmd.Parameters.AddWithValue("@UserId", userId);
            cmd.Parameters.AddWithValue("@Token", token);
            cmd.Parameters.AddWithValue("@Expiry", DateTime.Now.AddMinutes(30));

            cmd.ExecuteNonQuery();
        }

        string link = Request.Url.GetLeftPart(UriPartial.Authority) + "/ResetPassword.aspx?token=" + token;
        MailMessage mail = new MailMessage();
        mail.From = new MailAddress("kunalshinde215257@gmail.com");
        mail.To.Add(email);
        mail.Subject = "Password Reset";
        mail.Body = "Click link to reset password:\n\n" + link;

        SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
        smtp.Credentials = new NetworkCredential("kunalshinde215257@gmail.com", "jtapdjvwtqprqugy");
        smtp.EnableSsl = true;
        smtp.Send(mail);

        LblMessage.ForeColor = System.Drawing.Color.Green;
        LblMessage.Text = "Reset link sent to your email.";
    }

}