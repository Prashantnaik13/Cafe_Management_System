using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.Web.UI;

namespace Cafe_Website
{
    public partial class ManageUsers : Page
    {
        string cs = "server=localhost;uid=root;pwd=1234;database=cafe_website";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadUsers();
        }

        void LoadUsers()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                string query = @"SELECT user_id, fullname, username, email, phone, created_at
                                 FROM users
                                 ORDER BY user_id DESC";

                MySqlDataAdapter da = new MySqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                UsersGrid.DataSource = dt;
                UsersGrid.DataBind();
            }
        }

        protected void UsersGrid_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteUser")
            {
                int userId = Convert.ToInt32(e.CommandArgument);

                using (MySqlConnection con = new MySqlConnection(cs))
                {
                    con.Open();
                    MySqlCommand cmd = new MySqlCommand(
                        "DELETE FROM users WHERE user_id=@id", con);
                    cmd.Parameters.AddWithValue("@id", userId);
                    cmd.ExecuteNonQuery();
                }

                LoadUsers();
            }
        }
    }
}
