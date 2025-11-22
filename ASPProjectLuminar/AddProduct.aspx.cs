using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class AddProduct : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "select Category_id , C_Name from CategoryTab";
                DataSet ds = objcls.Fn_Dataset(s);
                ddlCategory.DataSource = ds;
                ddlCategory.DataTextField = "C_Name";
                ddlCategory.DataValueField = "Category_id";
                ddlCategory.DataBind();
                ddlCategory.Items.Insert(0, "--select--");
            }
            
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (fuImage.HasFile)
            {
                string imagePath = "~/upload/products/" + fuImage.FileName;
                fuImage.SaveAs(MapPath(imagePath));

                string categoryId = ddlCategory.SelectedItem.Value;
                string productName = txtProductName.Text.Trim();
                string description = txtDescription.Text.Trim();
                string price = txtPrice.Text.Trim();
                string quantity = txtQuantity.Text.Trim();

                string s = "INSERT INTO ProductTab VALUES (" + categoryId + ", '" + productName + "', " + price + ",'" + imagePath + "','" + description + "', " + quantity + ", 'active')";

                int i = objcls.Fn_NonQuery(s);

                if (i == 1)
                {
                    lblMessage.Text = "Product added successfully!";
                }
                else
                {
                    lblMessage.Text = "Error adding product.";
                }

                txtProductName.Text = "";
                txtDescription.Text = "";
                txtPrice.Text = "";
                txtQuantity.Text = "";
            }
            else
            {
                lblMessage.Text = "Please upload a product image.";
            }
        }
    }
}