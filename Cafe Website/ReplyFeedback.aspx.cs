using MySql.Data.MySqlClient;
using System;
using System.Configuration;

namespace Cafe_Website
{
    public partial class ReplyFeedback : System.Web.UI.Page
    {
        string cs = "server=localhost;user=root;password=1234;database=cafe_website;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    hfId.Value = Request.QueryString["id"];
                    LoadFeedback();
                }
            }
        }

        void LoadFeedback()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                string q = "SELECT name, email, message, reply FROM feedback WHERE id=@id";
                MySqlCommand cmd = new MySqlCommand(q, con);
                cmd.Parameters.AddWithValue("@id", hfId.Value);

                var dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["name"].ToString();
                    txtEmail.Text = dr["email"].ToString();
                    txtMessage.Text = dr["message"].ToString();
                    txtReply.Text = dr["reply"].ToString();
                }
            }
        }

        protected void btnReply_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                string q = @"UPDATE feedback 
                             SET reply=@reply, status='Replied', replied_at=NOW()
                             WHERE id=@id";
                MySqlCommand cmd = new MySqlCommand(q, con);
                cmd.Parameters.AddWithValue("@reply", txtReply.Text);
                cmd.Parameters.AddWithValue("@id", hfId.Value);
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("Reports.aspx");
        }
    }
}
