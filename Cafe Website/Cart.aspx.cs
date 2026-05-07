using Cafe_Website;
using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Cafe_Website
{
    public partial class Cart : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadCart();
        }

        private void LoadCart()
        {
            var cart = CartHelper.GetCart();

            CartGrid.DataSource = cart;
            CartGrid.DataBind();

            lblTotal.Text = CartHelper.GetCartTotal().ToString("0.00");
            btnCheckout.Visible = cart.Count > 0;
        }

        protected void CartGrid_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            var cart = CartHelper.GetCart();
            int index = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "RemoveItem")
                cart.RemoveAt(index);

            if (e.CommandName == "UpdateItem")
            {
                var row = CartGrid.Rows[index];
                var txtQty = (TextBox)row.FindControl("txtQty");

                if (int.TryParse(txtQty.Text, out int qty))
                    cart[index].Quantity = qty;
            }

            LoadCart();
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Checkout.aspx");
        }
    }
}
