using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class UserProductList : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }

        }

        private void BindProducts()
        {
            string categoryId = Session["CategoryId"] != null ? Session["CategoryId"].ToString() : "0";

            string query = "SELECT Product_Id, Category_Id, P_Name, P_Price, P_Image, P_Description, P_Stock, P_Status " +
                           "FROM ProductTab WHERE Category_Id = " + categoryId;

            DataSet ds = objcls.Fn_Dataset(query);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "SelectProduct")
            {
                string productId = e.CommandArgument.ToString();
                Session["ProductId"] = productId; 
                Response.Redirect("ViewOneProduct.aspx");
            }
        }
    }
}