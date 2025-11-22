using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class ViewOneProduct : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProduct();
            }
        }

        private void LoadProduct()
        {
            if (Session["ProductId"] == null)
            {
                lblMessage.Text = "Product not selected.";
                return;
            }

            string productId = Session["ProductId"].ToString();
            string query = "SELECT Product_Id, P_Name, P_Price, P_Image, P_Description, P_Stock " +
                           "FROM ProductTab WHERE Product_Id = " + productId;

            DataSet ds = objcls.Fn_Dataset(query);
            if (ds.Tables[0].Rows.Count > 0)
            {
                DataRow row = ds.Tables[0].Rows[0];
                lblName.Text = row["P_Name"].ToString();
                lblPrice.Text = row["P_Price"].ToString();
                lblDescription.Text = row["P_Description"].ToString();
                lblStock.Text = row["P_Stock"].ToString();
                imgProduct.ImageUrl = row["P_Image"].ToString();

                ViewState["Stock"] = Convert.ToInt32(row["P_Stock"]);
            }
        }

        protected void btnPlus_Click(object sender, EventArgs e)
        {
            int qty = Convert.ToInt32(txtQuantity.Text);
            int stock = Convert.ToInt32(ViewState["Stock"]);

            if (qty < stock)
                qty++;
            txtQuantity.Text = qty.ToString();
        }

        protected void btnMinus_Click(object sender, EventArgs e)
        {
            int qty = Convert.ToInt32(txtQuantity.Text);
            if (qty > 1)
                qty--;
            txtQuantity.Text = qty.ToString();
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please login to add items to your cart.";
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            int productId = Convert.ToInt32(Session["ProductId"]);
            int qty = Convert.ToInt32(txtQuantity.Text);
            decimal price = Convert.ToDecimal(lblPrice.Text);
            int stock = Convert.ToInt32(ViewState["Stock"]);

            if (qty > stock)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Quantity exceeds available stock.";
                return;
            }

            // --- Check if user already has a cart ---
            string checkCart = "SELECT Cart_Id FROM CartTab WHERE User_Id = " + userId + " AND Status = 'Active'";
            DataSet dsCart = objcls.Fn_Dataset(checkCart);
            int cartId;

            if (dsCart.Tables[0].Rows.Count > 0)
            {
                cartId = Convert.ToInt32(dsCart.Tables[0].Rows[0]["Cart_Id"]);
            }
            else
            {
                // Create a new active cart
                string createCart = "INSERT INTO CartTab (user_Id, created_At,updated_at, Status) OUTPUT INSERTED.Cart_Id VALUES (" + userId + ", GETDATE(),GETDATE(), 'Active')";
                cartId = Convert.ToInt32(objcls.Fn_Scalar(createCart));
            }

            // --- Check if product already in cart ---
            string checkItem = "SELECT cart_item_id, quantity FROM CartItemTab WHERE cart_id = " + cartId + " AND product_id = " + productId;
            DataSet dsItem = objcls.Fn_Dataset(checkItem);

            if (dsItem.Tables[0].Rows.Count > 0)
            {
                // Update quantity
                int existingQty = Convert.ToInt32(dsItem.Tables[0].Rows[0]["Quantity"]);
                int newQty = existingQty + qty;

                string updateItem = "UPDATE CartItemTab SET quantity = " + newQty + " WHERE cart_id = " + cartId + " AND product_id = " + productId;
                objcls.Fn_NonQuery(updateItem);
            }
            else
            {
                // Add new item
                string insertItem = "INSERT INTO CartItemTab (cart_id, product_id, quantity,added_at) VALUES (" +
                                    cartId + ", " + productId + ", " + qty + ",GETDATE())";
                objcls.Fn_NonQuery(insertItem);
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Added " + qty + " item(s) to cart!";
        }
    }
}