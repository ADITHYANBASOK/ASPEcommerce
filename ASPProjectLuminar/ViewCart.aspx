<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="ViewCart.aspx.cs" Inherits="ASPProjectLuminar.ViewCart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
        .cart-container {
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.15);
        }

        .cart-title {
            text-align: center;
            font-weight: 700;
            margin-bottom: 30px;
            color: #343a40;
        }

        .cart-table thead {
            background-color: #f8f9fa;
            font-weight: 600;
        }

        .cart-table img {
            width: 70px;
            height: 70px;
            border-radius: 8px;
            object-fit: cover;
        }

        .btn-remove {
            background-color: #dc3545;
            color: #fff;
            border: none;
            padding: 6px 12px;
            border-radius: 5px;
            transition: 0.3s;
        }

        .btn-remove:hover {
            background-color: #c82333;
        }

        .cart-total {
            text-align: right;
            font-size: 20px;
            font-weight: 700;
            margin-top: 20px;
            color: #28a745;
        }

        .btn-checkout {
            float: right;
            background-color: #28a745;
            color: #fff;
            border: none;
            padding: 10px 25px;
            border-radius: 8px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-checkout:hover {
            background-color: #218838;
        }

        .empty-cart {
            text-align: center;
            font-size: 18px;
            color: #777;
            margin-top: 30px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container cart-container">
        <h2 class="cart-title">🛒 Your Shopping Cart</h2>

        <asp:GridView ID="gvCart" runat="server" CssClass="table table-striped table-bordered cart-table"
    AutoGenerateColumns="False" OnRowCommand="gvCart_RowCommand">
    <Columns>
        <asp:TemplateField HeaderText="Image">
            <ItemTemplate>
                <img src='<%# ResolveUrl(Eval("P_Image").ToString()) %>' alt="Product" />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:BoundField DataField="P_Name" HeaderText="Product" />

        <%-- Quantity column with + and - buttons --%>
        <asp:TemplateField HeaderText="Quantity">
            <ItemTemplate>
                <div class="d-flex align-items-center justify-content-center">
                    <asp:Button ID="btnDecrease" runat="server" Text="-" CssClass="btn btn-sm btn-danger me-2"
                        CommandName="DecreaseQty" CommandArgument='<%# Eval("Cart_Item_Id") %>' />
                    <asp:Label ID="lblQuantity" runat="server" Text='<%# Eval("Quantity") %>' CssClass="mx-2" />
                    <asp:Button ID="btnIncrease" runat="server" Text="+" CssClass="btn btn-sm btn-success ms-2"
                        CommandName="IncreaseQty" CommandArgument='<%# Eval("Cart_Item_Id") %>' />
                </div>
            </ItemTemplate>
        </asp:TemplateField>

        <asp:BoundField DataField="Price" HeaderText="Price (₹)" DataFormatString="{0:N2}" />
        <asp:BoundField DataField="Subtotal" HeaderText="Subtotal (₹)" DataFormatString="{0:N2}" />

        <asp:TemplateField HeaderText="Action">
            <ItemTemplate>
                <asp:Button ID="btnRemove" runat="server" Text="Remove" CssClass="btn-remove"
                    CommandName="Remove" CommandArgument='<%# Eval("Cart_Item_Id") %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>



        <asp:Label ID="lblTotal" runat="server" CssClass="cart-total"></asp:Label>

        <div class="clearfix mt-4">
            <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout" CssClass="btn-checkout" OnClick="btnCheckout_Click" />
        </div>

        <div class="empty-cart">
            <asp:Label ID="lblMessage" runat="server" ForeColor="Gray"></asp:Label>
        </div>
    </div>
</asp:Content>
