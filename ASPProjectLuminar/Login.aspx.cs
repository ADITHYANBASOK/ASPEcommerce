using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPProjectLuminar
{
    public partial class Login : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return; // stop execution if validation fails
            }
            string s = "select count(Reg_id) from LoginTab where Username='" + txtUsername.Text + "' and Password = '" + txtPassword.Text + "'";
            Console.WriteLine("cid3 ");
            string cid = objcls.Fn_Scalar(s);
            Console.WriteLine("cid : {0}", cid);
            int cid1 = Convert.ToInt32(cid);
            if (cid1 == 1)
            {
                string str1 = "select Reg_Id from LoginTab where Username='" + txtUsername.Text + "' and Password = '" + txtPassword.Text + "'";
                string regid = objcls.Fn_Scalar(str1).ToString();
                Session["userid"] = regid;

                string str2 = "select Log_Type from LoginTab where Username='" + txtUsername.Text + "' and Password = '" + txtPassword.Text + "'";
                string logtype = objcls.Fn_Scalar(str2).ToString();
                if (logtype == "admin")
                {
                    Response.Redirect("AdminDashboad.aspx");
                }
                else if (logtype == "user")
                {
                    Response.Redirect("UserHome.aspx");
                }
                else
                {
                    
                    lblMessage.Text = "Something Wrong";
                }

            }
            else
            {

                lblMessage.Text = "Invalid Credential";
            }
        }
    }
}