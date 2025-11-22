using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;


namespace ASPProjectLuminar
{
    public partial class Order : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            // ✅ Main query joining OrderTab and PaymentTab
            string query = $@"
                SELECT 
                    o.Order_Id, 
                    o.Cart_Id,
                    p.Payment_Date, 
                    p.Payment_Status, 
                    o.Total_Amount
                FROM OrderTab o
                INNER JOIN PaymentTab p ON o.Cart_Id = p.Cart_Id
                WHERE o.User_Id = {userId}
                ORDER BY p.Payment_Date DESC";

            DataTable dtOrders = objcls.Fn_DataTable(query);

            // Add a new column to hold product list (HTML)
            dtOrders.Columns.Add("ItemList", typeof(string));

            // Loop through orders and fetch cart items
            foreach (DataRow orderRow in dtOrders.Rows)
            {
                int cartId = Convert.ToInt32(orderRow["Cart_Id"]);

                // ✅ Get product names & quantities from CartItemTab + ProductTab
                string itemsQuery = $@"
                    SELECT p.P_Name, ci.Quantity 
                    FROM CartItemTab ci
                    INNER JOIN ProductTab p ON ci.Product_Id = p.Product_Id
                    WHERE ci.Cart_Id = {cartId}";

                DataTable dtItems = objcls.Fn_DataTable(itemsQuery);

                // ✅ Build the HTML list of items
                StringBuilder sb = new StringBuilder();
                foreach (DataRow item in dtItems.Rows)
                {
                    sb.Append($"<li>{item["P_Name"]} - Qty: {item["Quantity"]}</li>");
                }

                orderRow["ItemList"] = sb.ToString();
            }

            rptOrders.DataSource = dtOrders;
            rptOrders.DataBind();
        }
    }
}