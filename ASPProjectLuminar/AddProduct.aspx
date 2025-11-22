<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="ASPProjectLuminar.AddProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
        .form-container {
            max-width: 700px;
            background: #fff;
            padding: 30px;
            margin: 30px auto;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .form-title {
            font-weight: 600;
            font-size: 1.5rem;
            margin-bottom: 25px;
            color: #212529;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container mt-4">
        <div class="form-container">
            <h4 class="form-title">Add New Product</h4>

            <div class="mb-3">
                <label for="ddlCategory" class="form-label">Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" required="true"></asp:DropDownList>
            </div>

            <div class="mb-3">
                <label for="txtProductName" class="form-label">Product Name</label>
                <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control" placeholder="Enter product name" required="true"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="fuImage" class="form-label">Product Image</label>
                <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
            </div>

            <div class="mb-3">
                <label for="txtDescription" class="form-label">Description</label>
                <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control" Rows="3" placeholder="Enter description"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="txtPrice" class="form-label">Price</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="Enter price"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="txtQuantity" class="form-label">Quantity</label>
                <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" placeholder="Enter quantity"></asp:TextBox>
            </div>

            <div class="text-end">
                <asp:Button ID="btnAdd" runat="server" Text="Add Product" CssClass="btn btn-primary" OnClick="btnAdd_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="mt-3 fw-semibold d-block"></asp:Label>
        </div>
    </div>
</asp:Content>
