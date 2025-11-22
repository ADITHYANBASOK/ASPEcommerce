using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class ViewAllUser : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            string query = "SELECT User_Id, U_Name, U_Email, Status FROM UserTab";
            DataTable dt = objcls.Fn_DataTable(query);
            gvUsers.DataSource = dt;
            gvUsers.DataBind();
        }

        protected void gvUsers_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "BlockUser")
            {
                string update = $"UPDATE UserTab SET Status='inactive' WHERE User_Id={userId}";
                objcls.Fn_NonQuery(update);
            }

            if (e.CommandName == "ActivateUser")
            {
                string update = $"UPDATE UserTab SET Status='active' WHERE User_Id={userId}";
                objcls.Fn_NonQuery(update);
            }

            LoadUsers();
        }
    }
}