using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;


namespace ASPProjectLuminar
{
    public partial class AddCategory : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            
            string imagePath = "~/upload/categories/"+fileImage.FileName;
            fileImage.SaveAs(MapPath(imagePath));

            string s = "insert into CategoryTab values('" + txtName.Text + "','" + txtDescription.Text.Trim() + "','" + imagePath + "','active')";
            int i = objcls.Fn_NonQuery(s);

            if (i == 1)
            {
                lblMessage.Text = "Category added successfully";
            }
            

           

            // Show confirmation message
            //ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Category added successfully!');", true);

            txtName.Text = "";
            txtDescription.Text = "";
        }
    }
}