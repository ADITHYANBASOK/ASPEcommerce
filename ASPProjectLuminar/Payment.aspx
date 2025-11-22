<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="ASPProjectLuminar.Payment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    .payment-container {
        max-width: 800px;
        margin: 40px auto;
        background: #fff;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 2px 15px rgba(0,0,0,0.1);
    }

    .payment-title {
        text-align: center;
        font-weight: 700;
        color: #343a40;
        margin-bottom: 30px;
    }

    .form-control {
        width: 100%;
        padding: 10px;
        border-radius: 6px;
        border: 1px solid #ccc;
        margin-bottom: 15px;
    }

    .btn-primary {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 6px;
        font-weight: 600;
    }

    .btn-primary:hover {
        background-color: #0069d9;
    }

    .btn-success {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 6px;
        font-weight: 600;
    }

    .btn-success:hover {
        background-color: #218838;
    }

    .info-text {
        font-size: 18px;
        font-weight: 500;
        color: #28a745;
        margin-top: 15px;
        text-align: center;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="container payment-container">
        <h2 class="text-center mb-4">💳 Secure Payment Portal</h2>

        <div class="text-center mb-4">
            <asp:Button ID="btnAddAccount" runat="server" Text="➕ Add Account Details" CssClass="btn btn-primary btn-switch"
                OnClick="btnAddAccount_Click" />
            <asp:Button ID="btnMakePayment" runat="server" Text="💰 Make Payment" CssClass="btn btn-success btn-switch"
                OnClick="btnMakePayment_Click" />
        </div>

        <!-- MultiView Section -->
        <asp:MultiView ID="mvPayment" runat="server">

            <!-- View 0: Add Account Details -->
            <asp:View ID="vwAddAccount" runat="server">
                <h4 class="text-center mb-3">🏦 Add Bank Account</h4>
                <div class="mb-3">
                    <label class="form-label">Account Type</label>
                    <asp:DropDownList ID="ddlAccountType" runat="server" CssClass="form-control">
                        <asp:ListItem>Saving</asp:ListItem>
                        <asp:ListItem>Current</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="mb-3">
                    <label class="form-label">Bank Name</label>
                    <asp:TextBox ID="txtBankName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="mb-3">
                    <label class="form-label">Account Number</label>
                    <asp:TextBox ID="txtAccountNo" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="mb-3">
                    <label class="form-label">Balance</label>
                    <asp:TextBox ID="txtBalance" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <asp:Button ID="btnSaveAccount" runat="server" Text="💾 Save Account" CssClass="btn btn-primary"
                    OnClick="btnSaveAccount_Click" />
            </asp:View>

            <!-- View 1: Make Payment -->
            <asp:View ID="vwMakePayment" runat="server">
                <h4 class="text-center mb-3">💸 Complete Your Payment</h4>
                <p class="text-center text-muted">Confirm your payment details and proceed securely.</p>

                <div class="text-center">
                    <asp:Button ID="btnPayNow" runat="server" Text="✅ Pay Now" CssClass="btn btn-success"
                        OnClick="btnPayNow_Click" />
                </div>
            </asp:View>

        </asp:MultiView>

        <asp:Label ID="lblPaymentStatus" runat="server" CssClass="success-message"></asp:Label>
    </div>
</asp:Content>
