using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;

namespace ASPProjectLuminar
{
    public partial class EditProduct : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void BindGrid()
        {
            string s = @"SELECT P.Product_Id AS ProductID, 
                                C.C_Name AS CategoryName, 
                                P.P_Name AS ProductName, 
                                P.P_Description AS Description, 
                                P.P_Price AS Price, 
                                P.P_Stock AS Quantity, 
                                P.P_Image AS ImagePath,
                                P.Category_Id AS CategoryID
                                FROM ProductTab P INNER JOIN CategoryTab C ON P.Category_Id = C.Category_id";

            DataSet ds = objcls.Fn_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            BindGrid();

            DropDownList ddlCategory = (DropDownList)GridView1.Rows[e.NewEditIndex].FindControl("ddlEditCategory");

            string s = "SELECT Category_id, C_Name FROM CategoryTab";
            DataSet ds = objcls.Fn_Dataset(s);
            ddlCategory.DataSource = ds;
            ddlCategory.DataTextField = "C_Name";
            ddlCategory.DataValueField = "Category_id";
            ddlCategory.DataBind();

            int categoryId = Convert.ToInt32(GridView1.DataKeys[e.NewEditIndex].Values["CategoryID"]);
            ddlCategory.SelectedValue = categoryId.ToString();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            BindGrid();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int productId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            GridViewRow row = GridView1.Rows[e.RowIndex];

            DropDownList ddlCategory = (DropDownList)row.FindControl("ddlEditCategory");
            TextBox txtProductName = (TextBox)row.FindControl("txtProductName");
            TextBox txtDescription = (TextBox)row.FindControl("txtDescription");
            TextBox txtPrice = (TextBox)row.FindControl("txtPrice");
            TextBox txtQuantity = (TextBox)row.FindControl("txtQuantity");
            FileUpload fileUpload = (FileUpload)row.FindControl("fileUploadEdit");
            HiddenField hdnOldImage = (HiddenField)row.FindControl("hdnOldImage");

            string newImagePath = hdnOldImage.Value;

            if (fileUpload.HasFile)
            {
                string folderPath = Server.MapPath("~/upload/products/");
                if (!Directory.Exists(folderPath))
                    Directory.CreateDirectory(folderPath);

                string fileName = Path.GetFileName(fileUpload.FileName);
                string fullPath = Path.Combine(folderPath, fileName);
                fileUpload.SaveAs(fullPath);

                newImagePath = "~/upload/products/" + fileName;
            }

            string query = @"UPDATE ProductTab 
                 SET 
                     Category_Id = " + ddlCategory.SelectedValue +
                     ", P_Name = '" + txtProductName.Text.Trim() +
                     "', P_Price = " + txtPrice.Text.Trim() +
                     ", P_Image = '" + newImagePath +
                     "', P_Description = '" + txtDescription.Text.Trim() +
                     "', P_Stock = " + txtQuantity.Text.Trim() +
                     " WHERE Product_Id = " + productId;

            int result = objcls.Fn_NonQuery(query);

            if (result == 1)
                lblMessage.Text = "Product updated successfully!";
            else
                lblMessage.Text = "Error updating product.";

            GridView1.EditIndex = -1;
            BindGrid();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int productId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string query = "DELETE FROM ProductTab WHERE Product_id=" + productId;
            int result = objcls.Fn_NonQuery(query);

            if (result == 1)
                lblMessage.Text = "Product deleted successfully!";
            else
                lblMessage.Text = "Error deleting product.";

            BindGrid();
        }
    }
}