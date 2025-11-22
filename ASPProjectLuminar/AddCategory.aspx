<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AddCategory.aspx.cs" Inherits="ASPProjectLuminar.AddCategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-container {
            max-width: 600px;
            margin: 0 auto;
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .form-title {
            font-weight: 600;
            font-size: 1.4rem;
            margin-bottom: 20px;
            color: #212529;
        }

        .btn-primary {
            width: 100%;
        }

        .image-preview {
            width: 100%;
            height: 150px;
            border: 1px solid #ddd;
            border-radius: 8px;
            object-fit: cover;
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="form-container">
            <h4 class="form-title">Add New Category</h4>
            
            <div class="mb-3">
                <label for="txtName" class="form-label">Category Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter category name"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="fileImage" class="form-label">Category Image</label>
                <asp:FileUpload ID="fileImage" runat="server" CssClass="form-control" onchange="previewImage(event)" />
                <img id="imgPreview" class="image-preview mt-2" alt="Preview Image" />
            </div>

            <div class="mb-3">
                <label for="txtDescription" class="form-label">Description</label>
                <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Enter category description"></asp:TextBox>
            </div>

            <div class="d-grid">
                <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Add Category" OnClick="btnSubmit_Click" />
            </div>

             <asp:Label ID="lblMessage" runat="server" CssClass="text-danger text-center d-block"></asp:Label>

        </div>
    </div>

    <script>
        function previewImage(event) {
            const img = document.getElementById('imgPreview');
            img.src = URL.createObjectURL(event.target.files[0]);
            img.style.display = 'block';
        }
    </script>
</asp:Content>
