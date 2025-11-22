using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPProjectLuminar
{
    public partial class Feedback : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string message = txtFeedback.Text.Trim();

            if (message == "")
            {
                lblMessage.Text = "Please enter your feedback.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // Get user ID from session
            int userId = Convert.ToInt32(Session["UserId"]);

            // Prepare query
            string query = $"INSERT INTO FeedbackTable(UserId, Message, FeedbackDate) VALUES ('{userId}','{message}',GETDATE())";

            // Execute query using Fn_NonQuery
            int i = objcls.Fn_NonQuery(query);

            if (i > 0)
            {
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Thank You! Your feedback has been submitted successfully.";
                txtFeedback.Text = ""; // Clear field
            }
            else
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error submitting feedback. Please try again.";
            }
        }

    }
}