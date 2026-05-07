using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.IO;
using System.Web.UI;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html.simpleparser;

namespace Cafe_Website
{
    public partial class Reports : System.Web.UI.Page
    {
        string cs = "server=localhost;user=root;password=1234;database=cafe_website;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSummary();
                LoadOrders();
            }
        }

        void LoadSummary()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                lblOrders.Text = new MySqlCommand("SELECT COUNT(*) FROM orders", con).ExecuteScalar().ToString();
                lblRevenue.Text = new MySqlCommand("SELECT IFNULL(SUM(total_amount),0) FROM orders", con).ExecuteScalar().ToString();
                lblSuppliers.Text = new MySqlCommand("SELECT COUNT(*) FROM suppliers", con).ExecuteScalar().ToString();
                lblUsers.Text = new MySqlCommand("SELECT COUNT(*) FROM users", con).ExecuteScalar().ToString();

                // ✅ Feedback count
                lblFeedbacks.Text = new MySqlCommand("SELECT COUNT(*) FROM feedback", con).ExecuteScalar().ToString();
            }
        }


        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            string type = ddlType.SelectedValue;

            if (type == "Orders") LoadOrders();
            else if (type == "Suppliers") LoadSuppliers();
            else if (type == "Staff") LoadStaff();
            else if (type == "Users") LoadUsers();
            else if (type == "Feedback") LoadFeedback(); 
        }

        // ===================== ORDERS =====================
        void LoadOrders()
        {
            lblReportTitle.Text = "Order Report";

            string q = @"SELECT order_id AS OrderID, customer_name, email, phone,
                                total_amount, status, created_at
                         FROM orders WHERE 1=1";

            using (MySqlConnection con = new MySqlConnection(cs))
            using (MySqlCommand cmd = new MySqlCommand())
            {
                cmd.Connection = con;
                DateTime fromDate, toDate;

                if (DateTime.TryParse(txtFrom.Text, out fromDate))
                {
                    q += " AND created_at >= @fromDate";
                    cmd.Parameters.AddWithValue("@fromDate", fromDate.Date);
                }
                if (DateTime.TryParse(txtTo.Text, out toDate))
                {
                    q += " AND created_at < @toDate";
                    cmd.Parameters.AddWithValue("@toDate", toDate.Date.AddDays(1));
                }

                cmd.CommandText = q;

                using (MySqlDataAdapter da = new MySqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvReports.DataSource = dt;
                    gvReports.DataBind();
                }
            }
        }

        // ===================== SUPPLIERS =====================
        void LoadSuppliers()
        {
            lblReportTitle.Text = "Supplier Report";
            BindGrid(@"SELECT SupplierId, SupplierName, ContactPerson, Phone,
                              Email, City, State, GSTNumber FROM suppliers");
        }

        // ===================== STAFF =====================
        void LoadStaff()
        {
            lblReportTitle.Text = "Staff Report";
            BindGrid(@"SELECT StaffID, FullName, Designation, MonthlySalary,
                              DateJoined, Status, Phone, Email FROM staff");
        }

        // ===================== USERS =====================
        void LoadUsers()
        {
            lblReportTitle.Text = "User Report";
            BindGrid(@"SELECT user_id, fullname, username, email, phone, created_at FROM users");
        }

        // ===================== FEEDBACK =====================
        void LoadFeedback()
        {
            lblReportTitle.Text = "Feedback Report";

            string q = @"SELECT 
                    id AS FeedbackID,
                    name,
                    email,
                    message,
                    rating,
                    created_at
                 FROM feedback
                 WHERE 1=1";

            using (MySqlConnection con = new MySqlConnection(cs))
            using (MySqlCommand cmd = new MySqlCommand())
            {
                cmd.Connection = con;

                DateTime fromDate, toDate;

                if (DateTime.TryParse(txtFrom.Text, out fromDate) &&
                    DateTime.TryParse(txtTo.Text, out toDate))
                {
                    q += " AND created_at >= @fromDate AND created_at < @toDate";
                    cmd.Parameters.AddWithValue("@fromDate", fromDate.Date);
                    cmd.Parameters.AddWithValue("@toDate", toDate.Date.AddDays(1));
                }

                // ✅ Ascending order by ID
                q += " ORDER BY id ASC";

                cmd.CommandText = q;

                using (MySqlDataAdapter da = new MySqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvReports.DataSource = dt;
                    gvReports.DataBind();
                }
            }
        }


        // ===================== BIND GRID =====================
        void BindGrid(string query)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            using (MySqlDataAdapter da = new MySqlDataAdapter(query, con))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvReports.DataSource = dt;
                gvReports.DataBind();
            }
        }

        // ===================== EXCEL =====================
        protected void btnExcel_Click(object sender, EventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", "attachment;filename=Report.xls");
            Response.ContentType = "application/vnd.ms-excel";

            using (StringWriter sw = new StringWriter())
            {
                HtmlTextWriter hw = new HtmlTextWriter(sw);
                gvReports.RenderControl(hw);
                Response.Output.Write(sw.ToString());
                Response.End();
            }
        }

        // ===================== PDF =====================
        protected void btnPdf_Click(object sender, EventArgs e)
        {
            Response.ContentType = "application/pdf";
            Response.AddHeader("content-disposition", "attachment;filename=Report.pdf");
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);

            using (StringWriter sw = new StringWriter())
            {
                HtmlTextWriter hw = new HtmlTextWriter(sw);
                gvReports.RenderControl(hw);

                using (StringReader sr = new StringReader(sw.ToString()))
                {
                    Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 10f, 10f);
                    PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
                    pdfDoc.Open();
                    HTMLWorker htmlparser = new HTMLWorker(pdfDoc);
                    htmlparser.Parse(sr);
                    pdfDoc.Close();
                }
            }
            Response.End();
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required for export
        }
    }
}
