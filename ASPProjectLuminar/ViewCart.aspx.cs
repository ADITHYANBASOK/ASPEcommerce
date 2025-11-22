using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class ViewCart : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadCart();
        }
        private void LoadCart()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            // Find active cart
            string getCart = "SELECT cart_id FROM CartTab WHERE user_id = " + userId + " AND status = 'Active'";
            DataSet dsCart = objcls.Fn_Dataset(getCart);

            if (dsCart.Tables[0].Rows.Count == 0)
            {
                gvCart.Visible = false;
                lblTotal.Visible = false;
                btnCheckout.Visible = false;
                lblMessage.Text = "Your cart is empty.";
                return;
            }

            int cartId = Convert.ToInt32(dsCart.Tables[0].Rows[0]["Cart_Id"]);

            // Get cart items with product details
            string query = @"SELECT CI.cart_item_id, P.P_Name, P.P_Image, CI.quantity, P.P_Price AS Price, 
                            (CI.quantity * P.P_Price) AS Subtotal
                            FROM CartItemTab CI
                            INNER JOIN ProductTab P ON CI.product_id = P.Product_Id
                            WHERE CI.cart_id = " + cartId;

            DataSet ds = objcls.Fn_Dataset(query);

            if (ds.Tables[0].Rows.Count > 0)
            {
                gvCart.DataSource = ds;
                gvCart.DataBind();

                decimal total = 0;
                foreach (DataRow row in ds.Tables[0].Rows)
                    total += Convert.ToDecimal(row["Subtotal"]);

                lblTotal.Text = "Total: ₹ " + total.ToString("0.00");
            }
            else
            {
                gvCart.Visible = false;
                lblTotal.Visible = false;
                btnCheckout.Visible = false;
                lblMessage.Text = "No items in your cart.";
            }
        }

        protected void gvCart_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                int cartItemId = Convert.ToInt32(e.CommandArgument);
                string deleteQuery = "DELETE FROM CartItemTab WHERE cart_item_id = " + cartItemId;
                objcls.Fn_NonQuery(deleteQuery);
                LoadCart();
            }
            else if (e.CommandName == "IncreaseQty" || e.CommandName == "DecreaseQty")
            {
                int cartItemId = Convert.ToInt32(e.CommandArgument);

                string getQtyQuery = "SELECT quantity FROM CartItemTab WHERE cart_item_id = " + cartItemId;
                DataSet ds = objcls.Fn_Dataset(getQtyQuery);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    int qty = Convert.ToInt32(ds.Tables[0].Rows[0]["quantity"]);

                    if (e.CommandName == "IncreaseQty")
                        qty++;
                    else if (e.CommandName == "DecreaseQty" && qty > 1)
                        qty--;

                    string updateQuery = "UPDATE CartItemTab SET quantity = " + qty + " WHERE cart_item_id = " + cartItemId;
                    objcls.Fn_NonQuery(updateQuery);

                    LoadCart();
                }
            }
        }



        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string getCart = "SELECT Cart_Id FROM CartTab WHERE user_id = " + userId + " AND Status = 'Active'";
            DataSet ds = objcls.Fn_Dataset(getCart);

            if (ds.Tables[0].Rows.Count > 0)
            {
                int cartId = Convert.ToInt32(ds.Tables[0].Rows[0]["Cart_Id"]);
                Session["CartId"] = cartId; // store active cart id

                Response.Redirect("Billing.aspx");
            }
            else
            {
                lblMessage.Text = "No active cart found.";
            }
        }
        }
}