<%@ Page Title="" Language="C#" MasterPageFile="~/Home.Master" AutoEventWireup="true" CodeBehind="AdminRegistration.aspx.cs" Inherits="ASPProjectLuminar.AdminRegistration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
        .form-container {
            max-width: 650px;
            margin: 0 auto;
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .form-title {
            font-weight: 600;
            font-size: 1.5rem;
            margin-bottom: 20px;
            text-align: center;
            color: #212529;
        }
        .image-preview {
            width: 100%;
            height: 150px;
            border: 1px solid #ccc;
            border-radius: 8px;
            object-fit: cover;
            display: none;
        }
        .message-label {
            text-align: center;
            margin-top: 15px;
            font-weight: 500;
        }
        .success {
            color: green;
        }
        .error {
            color: red;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="container mt-4 mb-5">
        <div class="form-container">
            <h4 class="form-title">Admin Registration</h4>

            <div class="mb-3">
                <label for="txtName" class="form-label">Full Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter full name"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="txtEmail" class="form-label">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email address" TextMode="Email"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="txtAge" class="form-label">Age</label>
                <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" placeholder="Enter your age" TextMode="Number"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="txtPhone" class="form-label">Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter phone number"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="filePhoto" class="form-label">Profile Photo</label>
                <asp:FileUpload ID="filePhoto" runat="server" CssClass="form-control" onchange="previewImage(event)" />
<%--                <img id="imgPreview" class="image-preview mt-2" alt="Photo Preview" />--%>
            </div>

            <div class="mb-3">
                <label for="txtAddress" class="form-label">Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"
                    placeholder="Enter address"></asp:TextBox>
            </div>

            <div class="mb-3">
                        <label for="txtUsername" class="form-label">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label for="txtPassword" class="form-label">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                    </div>

            <div class="d-grid">
                <asp:Button ID="btnRegister" runat="server" Text="Register Admin" CssClass="btn btn-primary"
                    OnClick="btnRegister_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="message-label" Visible="False"></asp:Label>
        </div>
    </div>

    <script>
        //function previewImage(event) {
        //    const img = document.getElementById('imgPreview');
        //    img.src = URL.createObjectURL(event.target.files[0]);
        //    img.style.display = 'block';
        //}
    </script>
</asp:Content>
