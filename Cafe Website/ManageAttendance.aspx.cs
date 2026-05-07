using MySql.Data.MySqlClient;
using System;
using System.Data;

namespace Cafe_Website
{
    public partial class ManageAttendance : System.Web.UI.Page
    {
        string cs = "server=localhost;database=cafe_website;uid=root;pwd=1234;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStaff();
                LoadAttendance();
            }
        }

        void LoadStaff()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                MySqlCommand cmd = new MySqlCommand(
                    "SELECT StaffID, FullName FROM staff", con);

                ddlStaff.DataSource = cmd.ExecuteReader();
                ddlStaff.DataTextField = "FullName";
                ddlStaff.DataValueField = "StaffID";
                ddlStaff.DataBind();
            }
        }

        protected void MarkAttendance(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                MySqlCommand cmd = new MySqlCommand(
                @"INSERT INTO staffattendance
                  (StaffID, AttendanceDate, Status)
                  VALUES (@sid, CURDATE(), @status)", con);

                cmd.Parameters.AddWithValue("@sid", ddlStaff.SelectedValue);
                cmd.Parameters.AddWithValue("@status", ddlStatus.SelectedValue);

                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "✅ Attendance marked successfully";
            LoadAttendance();
        }

        void LoadAttendance()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                MySqlDataAdapter da = new MySqlDataAdapter(
                @"SELECT s.FullName, a.AttendanceDate, a.Status
                  FROM staffattendance a
                  JOIN staff s ON a.StaffID = s.StaffID
                  ORDER BY a.AttendanceDate DESC", con);

                DataTable dt = new DataTable();
                da.Fill(dt);
                gvAttendance.DataSource = dt;
                gvAttendance.DataBind();
            }
        }
    }
}
