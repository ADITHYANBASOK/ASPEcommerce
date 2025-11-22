using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ASPProjectLuminar
{
    public partial class Payment : System.Web.UI.Page
    {
        ConnectionClass objcls = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                mvPayment.ActiveViewIndex = 0; // Default: Add Account view
            }
        }

        // Switch to Add Account View
        protected void btnAddAccount_Click(object sender, EventArgs e)
        {
            mvPayment.ActiveViewIndex = 0;
        }

        // Switch to Make Payment View
        protected void btnMakePayment_Click(object sender, EventArgs e)
        {
            mvPayment.ActiveViewIndex = 1;
        }

        // Save Account Details
        protected void btnSaveAccount_Click(object sender, EventArgs e)
        {
            string accType = ddlAccountType.SelectedValue;
            string bankName = txtBankName.Text.Trim();
            string accNo = txtAccountNo.Text.Trim();
            string balance = txtBalance.Text.Trim();

            if (string.IsNullOrWhiteSpace(accType) || string.IsNullOrWhiteSpace(bankName) ||
                string.IsNullOrWhiteSpace(accNo) || string.IsNullOrWhiteSpace(balance))
            {
                lblPaymentStatus.Text = "⚠️ Please fill all fields before saving.";
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);

            string insertQuery = $@"
                INSERT INTO AccountTab (User_Id, AccountType, BankName, AccountNo, Balance)
                VALUES ({userId}, '{accType}', '{bankName}', '{accNo}', '{balance}')";

            objcls.Fn_NonQuery(insertQuery);

            lblPaymentStatus.Text = "✅ Account details saved successfully!";
            mvPayment.ActiveViewIndex = 1; // Move to Payment View
        }

        // Handle Actual Payment
        protected void btnPayNow_Click(object sender, EventArgs e)
        {
            ServiceReference1.ServiceClient obj = new ServiceReference1.ServiceClient();

            int userId = Convert.ToInt32(Session["UserId"]);
            int cartId = Convert.ToInt32(Session["CartId"]);

            // Get cart total
            string totalQuery = $@"
        SELECT SUM(CI.quantity * P.P_Price) AS TotalAmount
        FROM CartItemTab CI
        INNER JOIN ProductTab P ON CI.product_id = P.Product_Id
        WHERE CI.cart_id = {cartId}";
            DataSet dsTotal = objcls.Fn_Dataset(totalQuery);

            if (dsTotal.Tables[0].Rows.Count == 0 || dsTotal.Tables[0].Rows[0]["TotalAmount"] == DBNull.Value)
            {
                lblPaymentStatus.Text = "❌ No items found in your cart!";
                return;
            }

            decimal totalAmount = Convert.ToDecimal(dsTotal.Tables[0].Rows[0]["TotalAmount"]);

            // Get account number for current user
            string getAccQuery = $"SELECT AccountNo FROM AccountTab WHERE User_Id = {userId}";
            DataSet dsAcc = objcls.Fn_Dataset(getAccQuery);

            if (dsAcc.Tables[0].Rows.Count == 0)
            {
                lblPaymentStatus.Text = "⚠️ Please add a bank account before making payment.";
                return;
            }

            string accNo = dsAcc.Tables[0].Rows[0]["AccountNo"].ToString();

            // Call WCF Check Balance
            string balanceStr = obj.check_Bal(accNo);

            if (balanceStr == "Account not found" || balanceStr.StartsWith("Error"))
            {
                lblPaymentStatus.Text = balanceStr;
                return;
            }

            decimal currentBalance = Convert.ToDecimal(balanceStr);
            if (currentBalance < totalAmount)
            {
                lblPaymentStatus.Text = "❌ Insufficient balance!";
                lblPaymentStatus.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // Call WCF to update balance
            string result = obj.update_Bal(accNo, totalAmount);
            if (!result.Contains("Successfully"))
            {
                lblPaymentStatus.Text = result;
                return;
            }

            // Insert payment and order details
            string paymentQuery = $@"
        INSERT INTO PaymentTab (User_Id, Cart_Id, Payment_Date, Payment_Status, Amount)
        VALUES ({userId}, {cartId}, GETDATE(), 'Success', {totalAmount})";
            objcls.Fn_NonQuery(paymentQuery);

            string orderQuery = $@"
        INSERT INTO OrderTab (User_Id, Cart_Id, Order_Date, Total_Amount, Status)
        VALUES ({userId}, {cartId}, GETDATE(), {totalAmount}, 'Placed')";
            objcls.Fn_NonQuery(orderQuery);

            // 7️⃣ Reduce product stock (based on quantity purchased)
            string cartItemsQuery = "SELECT product_id, quantity FROM CartItemTab WHERE cart_id = " + cartId;
            DataTable dtItems = objcls.Fn_DataTable(cartItemsQuery);

            foreach (DataRow item in dtItems.Rows)
            {
                int productId = Convert.ToInt32(item["product_id"]);
                int qtyPurchased = Convert.ToInt32(item["quantity"]);

                // Decrease product stock
                string updateProductStock = "UPDATE ProductTab SET P_Stock = P_Stock - " + qtyPurchased +
                                            " WHERE Product_Id = " + productId;
                objcls.Fn_NonQuery(updateProductStock);
            }

            string updateCart = $"UPDATE CartTab SET Status = 'Completed' WHERE cart_id = {cartId}";
            objcls.Fn_NonQuery(updateCart);

            lblPaymentStatus.Text = "✅ Payment Successful! Your order has been placed.";
            lblPaymentStatus.ForeColor = System.Drawing.Color.Green;

        }
    }
}