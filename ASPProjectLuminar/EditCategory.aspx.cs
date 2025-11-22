using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.IO;


namespace ASPProjectLuminar
{
    public partial class EditCategory : System.Web.UI.Page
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
            string s = "SELECT Category_id AS CategoryID, C_Name AS CategoryName, C_Discription AS Description, C_Image AS ImagePath FROM CategoryTab";
            DataSet ds = objcls.Fn_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            BindGrid();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int categoryId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            GridViewRow row = GridView1.Rows[e.RowIndex];

            TextBox txtCategoryName = (TextBox)row.FindControl("txtCategoryName");
            TextBox txtDescription = (TextBox)row.FindControl("txtDescription");
            FileUpload fileUpload = (FileUpload)row.FindControl("fileUploadEdit");
            HiddenField hdnOldImage = (HiddenField)row.FindControl("hdnOldImage");

            string newImagePath = hdnOldImage.Value; 

            if (fileUpload.HasFile)
            {
                string folderPath = Server.MapPath("~/upload/categories/");
                if (!Directory.Exists(folderPath))
                    Directory.CreateDirectory(folderPath);

                string fileName = Path.GetFileName(fileUpload.FileName);
                string fullPath = Path.Combine(folderPath, fileName);
                fileUpload.SaveAs(fullPath);

                newImagePath = "~/upload/categories/" + fileName;
            }

            string query = "UPDATE CategoryTab SET C_Name='" + txtCategoryName.Text.Trim() +
                           "', C_Discription='" + txtDescription.Text.Trim() +
                           "', C_Image='" + newImagePath + "' WHERE Category_id=" + categoryId;

            int result = objcls.Fn_NonQuery(query);

            if (result == 1)
            {
                lblMessage.Text = "Category updated successfully!";
            }

            GridView1.EditIndex = -1;
            BindGrid();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int categoryId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string query = "DELETE FROM CategoryTab WHERE Category_id=" + categoryId;
            int result = objcls.Fn_NonQuery(query);

            if (result == 1)
            {
                lblMessage.Text = "Category deleted successfully!";
            }

            BindGrid();
        }
    }
}