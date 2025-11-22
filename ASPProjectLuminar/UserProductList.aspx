<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="UserProductList.aspx.cs" Inherits="ASPProjectLuminar.UserProductList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .product-box {
            display: flex;
            align-items: center;
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 15px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            background-color: #fff;
            transition: 0.3s;
        }

        .product-box:hover {
            transform: scale(1.02);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .product-img {
            width: 180px;
            height: 180px;
            object-fit: cover;
            border-radius: 10px;
            margin-right: 20px;
        }

        .product-info {
            flex: 1;
        }

        .product-name {
            font-weight: 700;
            font-size: 18px;
            color: #333;
        }

        .product-price {
            color: #28a745;
            font-weight: 600;
            margin: 8px 0;
        }

        .product-desc {
            font-size: 14px;
            color: #666;
        }
    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <asp:DataList ID="DataList1" runat="server" RepeatColumns="1" RepeatDirection="Vertical"
            CellPadding="10" OnItemCommand="DataList1_ItemCommand">
            <ItemTemplate>
                <div class="product-box">
                    <asp:ImageButton ID="imgProduct" runat="server"
                        ImageUrl='<%# ResolveUrl(Eval("P_Image").ToString()) %>'
                        CommandArgument='<%# Eval("Product_Id") %>'
                        CommandName="SelectProduct"
                        CssClass="product-img" />

                    <div class="product-info">
                        <div class="product-name"><%# Eval("P_Name") %></div>
                        <div class="product-price">₹ <%# Eval("P_Price") %></div>
                        <div class="product-desc"><%# Eval("P_Description") %></div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>
