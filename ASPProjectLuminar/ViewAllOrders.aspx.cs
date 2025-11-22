using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class ViewAllOrders : System.Web.UI.Page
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
            string query = @"
                SELECT 
                    o.Order_Id,
                    o.User_Id,
                    o.Total_Amount,
                    o.Status,
                    o.Order_Date,
                    p.Payment_Status
                FROM OrderTab o
                INNER JOIN PaymentTab p ON o.Cart_Id = p.Cart_Id
                ORDER BY o.Order_Id DESC";

            DataTable dt = objcls.Fn_DataTable(query);
            gvOrders.DataSource = dt;
            gvOrders.DataBind();
        }

        protected void gvOrders_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeliverOrder")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);

                string updateQuery = $@"
                    UPDATE OrderTab
                    SET Status = 'Delivered'
                    WHERE Order_Id = {orderId}";

                objcls.Fn_NonQuery(updateQuery);

                LoadOrders(); // refresh table
            }
        }
    }
}