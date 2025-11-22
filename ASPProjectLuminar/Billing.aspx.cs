using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class Billing : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadBillingDetails();
        }

        private void LoadBillingDetails()
        {
            if (Session["CartId"] == null)
            {
                Response.Redirect("ViewCart.aspx");
                return;
            }

            int cartId = Convert.ToInt32(Session["CartId"]);
            string query = @"SELECT P.P_Name, P.P_Image, CI.Quantity, P.P_Price AS Price,
                            (CI.Quantity * P.P_Price) AS Subtotal
                            FROM CartItemTab CI
                            INNER JOIN ProductTab P ON CI.Product_Id = P.Product_Id
                            WHERE CI.Cart_Id = " + cartId;

            DataSet ds = objcls.Fn_Dataset(query);

            gvBilling.DataSource = ds;
            gvBilling.DataBind();

            decimal total = 0;
            foreach (DataRow row in ds.Tables[0].Rows)
                total += Convert.ToDecimal(row["Subtotal"]);

            lblTotal.Text = "Total Amount: ₹ " + total.ToString("0.00");
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (Session["CartId"] == null) return;
            int cartId = Convert.ToInt32(Session["CartId"]);

            // Save order info or mark cart as completed
            //string updateCart = "UPDATE CartTab SET Status='Completed' WHERE Cart_Id=" + cartId;
            //objcls.Fn_NonQuery(updateCart);

            // Redirect to Payment Page
            Response.Redirect("Payment.aspx");
        }
    }
}