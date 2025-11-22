using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Net.Mail;
using System.Net;

namespace ASPProjectLuminar
{
    public partial class AdminFeedback : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeedback();
            }
        }
        private void LoadFeedback()
        {
            string query = "SELECT FeedbackId, UserId, Message, ReplyMessage, FeedbackStatus, FeedbackDate FROM FeedbackTable ORDER BY FeedbackId DESC";
            DataTable dt = objcls.Fn_DataTable(query);

            gvFeedback.DataSource = dt;
            gvFeedback.DataBind();
        }

        protected void gvFeedback_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Reply")
            {
                string[] values = e.CommandArgument.ToString().Split(',');

                string feedbackId = values[0];
                string userId = values[1];

                hfFeedbackId.Value = feedbackId;
                hfUserId.Value = userId;

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup",
    "var myModal = new bootstrap.Modal(document.getElementById('replyModal')); myModal.show();",
    true);
            }
        }
        private void SendReplyEmail(string email, string name, string replyMessage)
        {
            MailMessage mail = new MailMessage();
            mail.To.Add(email);
            mail.From = new MailAddress("projectasp17@gmail.com");
            mail.Subject = "Feedback Reply";
            mail.Body = $"Hello {name},<br/><br/>Your reply: {replyMessage}";
            mail.IsBodyHtml = true;

            SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
            smtp.EnableSsl = true;
            smtp.Credentials = new NetworkCredential("projectasp17@gmail.com", "qnxb ulyi iihm rhwa");
            smtp.Send(mail);
        }

        protected void btnSendReply_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(hfUserId.Value);

            string feedbackId = hfFeedbackId.Value;
            string reply = txtReply.Text.Trim();
            

            if (reply == "")
                return;

            string updateQuery = $@"
                    UPDATE FeedbackTable 
                    SET ReplyMessage = '{reply}', FeedbackStatus = 1 
                    WHERE FeedbackId = '{feedbackId}'";

            objcls.Fn_NonQuery(updateQuery);
            string getUserQuery = $"SELECT U_Name, U_Email FROM UserTab WHERE User_Id={userId}";
            DataTable dt = objcls.Fn_DataTable(getUserQuery);

            if (dt.Rows.Count > 0)
            {
                string userName = dt.Rows[0]["U_Name"].ToString();
                string userEmail = dt.Rows[0]["U_Email"].ToString();

                // 3. Send reply email
                SendReplyEmail(userEmail, userName, reply);
            }


            LoadFeedback();

            // Close modal
            ScriptManager.RegisterStartupScript(this, this.GetType(), "CloseModal",
    "var myModalEl = document.getElementById('replyModal'); var modal = bootstrap.Modal.getInstance(myModalEl); modal.hide();",
    true);


            txtReply.Text = "";
        }
    }
}