<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="UserHome.aspx.cs" Inherits="ASPProjectLuminar.UserHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .category-box {
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 15px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            transition: 0.3s;
            background: #fff;
        }

        .category-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }

        .category-img {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border-radius: 10px;
        }

        .category-name {
            font-weight: 600;
            margin-top: 10px;
            color: #333;
        }

        .category-desc {
            color: #666;
            font-size: 14px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <h2 class="text-center mb-4"> Caterories</h2>
        <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" RepeatDirection="Horizontal"
            CellPadding="10" OnItemCommand="DataList1_ItemCommand" Width="1220px">
            <ItemTemplate>
                <div class="category-box">
                    <asp:ImageButton ID="imgCategory" runat="server"
                        ImageUrl='<%# ResolveUrl(Eval("C_Image").ToString()) %>'
                        CommandArgument='<%# Eval("Category_id") %>'
                        CommandName="SelectCategory"
                        CssClass="category-img" />
                    <div class="category-name"><%# Eval("C_Name") %></div>
                    <div class="category-desc"><%# Eval("C_Discription") %></div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>
