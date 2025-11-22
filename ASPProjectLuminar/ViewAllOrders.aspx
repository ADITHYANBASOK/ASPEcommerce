<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ViewAllOrders.aspx.cs" Inherits="ASPProjectLuminar.ViewAllOrders" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .table-container {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        .status-badge {
            padding: 6px 12px;
            font-size: 0.85rem;
            border-radius: 5px;
        }
        .btn-deliver {
            background-color: #28a745;
            color: #fff;
        }
        .btn-deliver:hover {
            background-color: #218838;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <h2 class="mb-4">📦 All Orders</h2>

    <div class="table-container">

        <asp:GridView ID="gvOrders" runat="server" CssClass="table table-bordered table-striped"
            AutoGenerateColumns="False" OnRowCommand="gvOrders_RowCommand">

            <Columns>

                <asp:BoundField DataField="Order_Id" HeaderText="Order ID" />

                <asp:BoundField DataField="User_Id" HeaderText="User ID" />

                <asp:BoundField DataField="Total_Amount" HeaderText="Amount (₹)" />

                <asp:BoundField DataField="Payment_Status" HeaderText="Payment Status" />

                <asp:TemplateField HeaderText="Order Status">
                    <ItemTemplate>
                         <%# Eval("Status").ToString() == "Placed" 
                            ? "<span class='badge bg-warning status-badge'>Placed</span>"
                            : "<span class='badge bg-success status-badge'>Delivered</span>" %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="Order_Date" HeaderText="Order Date" DataFormatString="{0:dd-MM-yyyy}" />

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button ID="btnDeliver" runat="server" Text="Mark as Delivered"
                             CssClass="btn btn-deliver btn-sm"
                             CommandName="DeliverOrder"
                             Visible='<%# Eval("Status").ToString() == "Placed" %>'
                             CommandArgument='<%# Eval("Order_Id") %>' />
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>

    </div>
</asp:Content>
