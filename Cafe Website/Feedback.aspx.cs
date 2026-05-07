using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.Text;

namespace Cafe_Website
{
    public partial class Feedback : System.Web.UI.Page
    {
        string cs = "server=localhost;user=root;password=1234;database=cafe_website;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadFeedback();
        }

        void LoadFeedback()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                string q = "SELECT * FROM feedback WHERE 1=1";

                if (!string.IsNullOrEmpty(txtSearch.Text))
                    q += " AND (name LIKE @s OR message LIKE @s)";

                if (!string.IsNullOrEmpty(rbRating.SelectedValue))
                    q += " AND rating=@r";


                MySqlCommand cmd = new MySqlCommand(q, con);
                if (!string.IsNullOrEmpty(txtSearch.Text))
                    cmd.Parameters.AddWithValue("@s", "%" + txtSearch.Text + "%");
                if (!string.IsNullOrEmpty(rbRating.SelectedValue))
                    cmd.Parameters.AddWithValue("@r", rbRating.SelectedValue);


                MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvFeedback.DataSource = dt;
                gvFeedback.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadFeedback();
        }

        protected void gvFeedback_PageIndexChanging(object sender, System.Web.UI.WebControls.GridViewPageEventArgs e)
        {
            gvFeedback.PageIndex = e.NewPageIndex;
            LoadFeedback();
        }

        protected void gvFeedback_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteRow")
            {
                using (MySqlConnection con = new MySqlConnection(cs))
                {
                    con.Open();
                    new MySqlCommand("DELETE FROM feedback WHERE id=@id", con)
                    { Parameters = { new MySqlParameter("@id", id) } }.ExecuteNonQuery();
                }
                LoadFeedback();
            }

            if (e.CommandName == "Reply")
            {
                Response.Redirect("ReplyFeedback.aspx?id=" + id);
            }
        }

        public string GetStars(int rating)
        {
            StringBuilder sb = new StringBuilder();
            for (int i = 1; i <= 5; i++)
                sb.Append(i <= rating ? "★" : "☆");
            return $"<span class='star'>{sb}</span>";
        }
    }
}
