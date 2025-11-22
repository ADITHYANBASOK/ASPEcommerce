using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPProjectLuminar
{
    public partial class UserRegistration : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;
            string sel = "select max(Reg_id) from LoginTab";
            string maxregId = objcls.Fn_Scalar(sel).ToString();
            int reg_id = 0;
            if (maxregId == "")
            {
                reg_id = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(maxregId);
                reg_id = newregid + 1;
            }
            string p = "~/upload/user/" + fuPhoto.FileName;
            fuPhoto.SaveAs(MapPath(p));

            string ins = "insert into UserTab values(" + reg_id + ",'" + txtName.Text + "','" + txtEmail.Text + "'," + txtPhone.Text + ",'" + p + "','" + txtAddress.Text + "','"+txtPincode+"','active')";
            int i = objcls.Fn_NonQuery(ins);
            if (i == 1)
            {
                string inslog = "Insert into LoginTab values(" + reg_id + ",'" + txtUsername.Text + "','" + txtPassword.Text + "','user')";
                int j = objcls.Fn_NonQuery(inslog);
                if (i == 1 && j == 1)
                {
                    lblMessage.Visible = true;
                    lblMessage.Text = "user registered successfully!";
                }
                else
                {
                    lblMessage.Visible = true;
                    lblMessage.Text = "Registration failed. Please try again.";
                   
                }
            }
        }
    }
}