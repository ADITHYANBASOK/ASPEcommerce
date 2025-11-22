<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Billing.aspx.cs" Inherits="ASPProjectLuminar.Billing" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    .billing-container {
        max-width: 900px;
        margin: 40px auto;
        background: #fff;
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 2px 15px rgba(0,0,0,0.1);
    }
    .billing-title {
        text-align: center;
        font-weight: 700;
        color: #343a40;
        margin-bottom: 25px;
    }
    .table th {
        background: #f8f9fa;
    }
    .total-box {
        text-align: right;
        font-size: 20px;
        font-weight: bold;
        color: #28a745;
        margin-top: 15px;
    }
    .billing-form label {
        font-weight: 600;
        margin-top: 10px;
    }
    .btn-placeorder {
        display: block;
        width: 100%;
        margin-top: 25px;
        background-color: #28a745;
        color: #fff;
        border: none;
        padding: 12px;
        border-radius: 8px;
        font-size: 16px;
        font-weight: 600;
        transition: 0.3s;
    }
    .btn-placeorder:hover {
        background-color: #218838;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container billing-container">
    <h2 class="billing-title">🧾 Billing Details</h2>

    <asp:GridView ID="gvBilling" runat="server" CssClass="table table-bordered" AutoGenerateColumns="False">
        <Columns>
            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <img src='<%# ResolveUrl(Eval("P_Image").ToString()) %>' alt="Product" style="width:70px;height:70px;object-fit:cover;border-radius:8px;" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="P_Name" HeaderText="Product" />
            <asp:BoundField DataField="Quantity" HeaderText="Qty" />
            <asp:BoundField DataField="Price" HeaderText="Price (₹)" DataFormatString="{0:N2}" />
            <asp:BoundField DataField="Subtotal" HeaderText="Subtotal (₹)" DataFormatString="{0:N2}" />
        </Columns>
    </asp:GridView>

    <asp:Label ID="lblTotal" runat="server" CssClass="total-box"></asp:Label>

    <div class="billing-form mt-4">
        <h4>Shipping Information</h4>
        <div class="form-group">
            <label>Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
        </div>
        <div class="form-group">
            <label>Address</label>
            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
        </div>
        <div class="form-group">
            <label>Phone</label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
        </div>
        <div class="form-group">
            <label>Payment Method</label>
            <asp:DropDownList ID="ddlPayment" runat="server" CssClass="form-control">
                <asp:ListItem>Cash on Delivery</asp:ListItem>
                <asp:ListItem>UPI / NetBanking</asp:ListItem>
                <asp:ListItem>Credit / Debit Card</asp:ListItem>
            </asp:DropDownList>
        </div>
        <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" CssClass="btn-placeorder" OnClick="btnPlaceOrder_Click" />
    </div>

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
</div>
</asp:Content>
