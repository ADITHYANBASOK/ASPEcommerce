<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Order.aspx.cs" Inherits="ASPProjectLuminar.Order" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .order-card {
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: all 0.3s ease-in-out;
        }
        .order-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 14px rgba(0,0,0,0.15);
        }
        .order-header {
            background-color: #007bff;
            color: white;
            padding: 10px 15px;
            border-top-left-radius: 12px;
            border-top-right-radius: 12px;
        }
        .order-body {
            padding: 20px;
        }
        .status {
            font-weight: 600;
        }
        .status-success {
            color: green;
        }
        .status-pending {
            color: orange;
        }
        .status-failed {
            color: red;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <h2 class="text-center mb-4">📦 My Orders</h2>

        <asp:Repeater ID="rptOrders" runat="server">
            <ItemTemplate>
                <div class="card order-card mb-4">
                    <div class="order-header d-flex justify-content-between align-items-center">
                        <span><b>Order ID:</b> <%# Eval("Order_Id") %></span>
                        <span class="badge bg-light text-dark"><%# Eval("Payment_Status") %></span>
                    </div>
                    <div class="order-body">
                        <p><b>Date:</b> <%# Eval("Payment_Date", "{0:dd MMM yyyy, hh:mm tt}") %></p>
                        <p><b>Total Amount:</b> ₹<%# Eval("Total_Amount") %></p>
                        <p><b>Status:</b> 
                            <span class="status <%# Eval("Payment_Status").ToString() == "Success" ? "status-success" : (Eval("Payment_Status").ToString() == "Pending" ? "status-pending" : "status-failed") %>">
                                <%# Eval("Payment_Status") %>
                            </span>
                        </p>
                        <hr />
                        <h6>🛍️ Ordered Items:</h6>
                        <ul>
                            <%# Eval("ItemList") %>
                        </ul>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

</asp:Content>
