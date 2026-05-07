using iTextSharp.text;
using iTextSharp.text.pdf;
using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Cafe_Website
{
    public partial class OrderSuccess : Page
    {
        string cs = "server=localhost;database=cafe_website;uid=root;pwd=1234;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadOrder();
        }

        void LoadOrder()
        {
            int orderId = 0;

            if (Request.QueryString["orderId"] != null)
                int.TryParse(Request.QueryString["orderId"], out orderId);
            else if (Session["OrderId"] != null)
                int.TryParse(Session["OrderId"].ToString(), out orderId);

            if (orderId == 0)
            {
                lblOrderId.Text = "Invalid Order";
                return;
            }

            lblOrderId.Text = orderId.ToString();

            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                // ======================
                // ORDER HEADER (SOURCE OF TRUTH)
                // ======================
                MySqlCommand cmd = new MySqlCommand(
                    @"SELECT customer_name, address, total_amount, status, created_at
                      FROM orders WHERE order_id=@id", con);
                cmd.Parameters.AddWithValue("@id", orderId);

                using (MySqlDataReader r = cmd.ExecuteReader())
                {
                    if (r.Read())
                    {
                        lblCustomer.Text = r["customer_name"].ToString();
                        lblAddress.Text = r["address"].ToString();
                        lblTotal.Text = Convert.ToDecimal(r["total_amount"]).ToString("0.00");
                        lblStatus.Text = r["status"].ToString();
                        lblDate.Text = Convert.ToDateTime(r["created_at"])
                                       .ToString("dd MMM yyyy hh:mm tt");
                    }
                    else
                    {
                        lblCustomer.Text = "Order not found";
                        return;
                    }
                }

                // ======================
                // ORDER ITEMS
                // ======================
                MySqlDataAdapter da = new MySqlDataAdapter(
                    @"SELECT product_name, quantity, price
                      FROM order_items WHERE order_id=@id", con);
                da.SelectCommand.Parameters.AddWithValue("@id", orderId);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvItems.DataSource = dt;
                gvItems.DataBind();
                gvItems.Visible = dt.Rows.Count > 0;
            }
        }

        // ======================
        // DOWNLOAD PDF RECEIPT
        // ======================
        protected void btnPdf_Click(object sender, EventArgs e)
        {
            // Re-load to ensure GridView data exists
            LoadOrder();

            Document doc = new Document(PageSize.A4);
            MemoryStream ms = new MemoryStream();
            PdfWriter.GetInstance(doc, ms);

            doc.Open();

            doc.Add(new Paragraph("Cafe Delight"));
            doc.Add(new Paragraph("Order Receipt"));
            doc.Add(new Paragraph("------------------------------------"));
            doc.Add(new Paragraph("Order ID: " + lblOrderId.Text));
            doc.Add(new Paragraph("Customer: " + lblCustomer.Text));
            doc.Add(new Paragraph("Address: " + lblAddress.Text));
            doc.Add(new Paragraph("Date: " + lblDate.Text));
            doc.Add(new Paragraph("Status: " + lblStatus.Text));
            doc.Add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(4);
            table.WidthPercentage = 100;

            table.AddCell("Item");
            table.AddCell("Qty");
            table.AddCell("Price");
            table.AddCell("Total");

            foreach (GridViewRow row in gvItems.Rows)
            {
                string item = row.Cells[0].Text;
                int qty = Convert.ToInt32(row.Cells[1].Text);
                decimal price = Convert.ToDecimal(row.Cells[2].Text);
                decimal lineTotal = qty * price;

                table.AddCell(item);
                table.AddCell(qty.ToString());
                table.AddCell(price.ToString("0.00"));
                table.AddCell(lineTotal.ToString("0.00"));
            }

            doc.Add(table);
            doc.Add(new Paragraph(" "));

            // ======================
            // SERVICE CHARGES & TOTAL
            // ======================
            decimal serviceCharge = 40;
            decimal finalTotal = Convert.ToDecimal(lblTotal.Text);
            decimal subtotal = finalTotal - serviceCharge;

            doc.Add(new Paragraph("Subtotal: ₹ " + subtotal.ToString("0.00")));
            doc.Add(new Paragraph("Service Charges: ₹ " + serviceCharge.ToString("0.00")));
            doc.Add(new Paragraph("------------------------------------"));
            doc.Add(new Paragraph("Total Amount: ₹ " + finalTotal.ToString("0.00")));

            doc.Close();

            Response.ContentType = "application/pdf";
            Response.AddHeader(
                "content-disposition",
                "attachment;filename=Order_" + lblOrderId.Text + ".pdf");
            Response.BinaryWrite(ms.ToArray());
            Response.End();
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            Response.Redirect("Home.aspx");
        }

        protected void btnFeedback_Click(object sender, EventArgs e)
        {
            Response.Redirect("CustomerFeedback.aspx");
        }
    }
}
