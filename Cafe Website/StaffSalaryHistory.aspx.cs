using MySql.Data.MySqlClient;
using System;
using System.Data;

namespace Cafe_Website
{
    public partial class StaffSalaryHistory : System.Web.UI.Page
    {
        string cs = "server=localhost;database=cafe_website;uid=root;pwd=1234;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadHistory();
        }

        void LoadHistory()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                MySqlDataAdapter da = new MySqlDataAdapter(
                @"SELECT s.FullName,
                         h.ChangeType,
                         h.ChangeAmount,
                         h.OldSalary,
                         h.NewSalary,
                         DATE_FORMAT(h.ChangeDate,'%d %b %Y %h:%i %p') AS ChangeDate
                  FROM staffsalaryhistory h
                  JOIN staff s ON h.StaffID = s.StaffID
                  ORDER BY h.ChangeDate DESC", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvHistory.DataSource = dt;
                gvHistory.DataBind();
            }
        }
    }
}
