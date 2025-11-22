using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class UserHome : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
            }

        }
        private void BindCategories()
        {
            string query = "SELECT Category_id, C_Name, C_Discription, C_Image FROM CategoryTab WHERE C_Status='active'";
            DataSet ds = objcls.Fn_Dataset(query);

            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void DataList1_ItemCommand(object source, System.Web.UI.WebControls.DataListCommandEventArgs e)
        {
            if (e.CommandName == "SelectCategory")
            {
                string categoryId = e.CommandArgument.ToString();
                Session["CategoryID"] = categoryId;
                Response.Redirect("UserProductList.aspx");
            }
        }
    }
}