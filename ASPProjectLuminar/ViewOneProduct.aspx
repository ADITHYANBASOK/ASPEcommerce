<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="ViewOneProduct.aspx.cs" Inherits="ASPProjectLuminar.ViewOneProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .product-container {
            display: flex;
            align-items: flex-start;
            gap: 40px;
            background-color: #fff;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            margin-top: 30px;
        }

        .product-img {
            width: 300px;
            height: 300px;
            object-fit: cover;
            border-radius: 10px;
            border: 1px solid #ddd;
        }

        .product-details {
            flex: 1;
        }

        .product-name {
            font-size: 24px;
            font-weight: 700;
            color: #333;
            margin-bottom: 10px;
        }

        .product-price {
            font-size: 20px;
            font-weight: 600;
            color: #28a745;
            margin-bottom: 10px;
        }

        .product-desc {
            color: #666;
            font-size: 15px;
            margin-bottom: 20px;
        }

        .quantity-box {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 20px;
        }

        .qty-btn {
            background-color: #007bff;
            color: #fff;
            border: none;
            width: 35px;
            height: 35px;
            border-radius: 5px;
            font-size: 18px;
            cursor: pointer;
        }

        .qty-btn:disabled {
            background-color: #ccc;
            cursor: not-allowed;
        }

        .qty-value {
            width: 60px;
            text-align: center;
            font-size: 16px;
            font-weight: 600;
        }

        .btn-add-cart {
            background-color: #28a745;
            color: #fff;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-add-cart:hover {
            background-color: #218838;
        }

        .stock-label {
            color: #888;
            font-size: 13px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="product-container">
            <asp:Image ID="imgProduct" runat="server" CssClass="product-img" />

            <div class="product-details">
                <div class="product-name"><asp:Label ID="lblName" runat="server"></asp:Label></div>
                <div class="product-price">₹ <asp:Label ID="lblPrice" runat="server"></asp:Label></div>
                <div class="product-desc"><asp:Label ID="lblDescription" runat="server"></asp:Label></div>
                <div class="stock-label">Available Stock: <asp:Label ID="lblStock" runat="server"></asp:Label></div>

                <div class="quantity-box">
                    <asp:Button ID="btnMinus" runat="server" Text="−" CssClass="qty-btn" OnClick="btnMinus_Click" />
                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="qty-value" Text="1" ReadOnly="true"></asp:TextBox>
                    <asp:Button ID="btnPlus" runat="server" Text="+" CssClass="qty-btn" OnClick="btnPlus_Click" />
                </div>

                <asp:Button ID="btnAddToCart" runat="server" Text="🛒 Add to Cart" CssClass="btn-add-cart" OnClick="btnAddToCart_Click" />

                <br /><br />
                <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
            </div>
        </div>
    </div>
</asp:Content>

