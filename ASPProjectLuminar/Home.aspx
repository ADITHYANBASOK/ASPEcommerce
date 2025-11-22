<%@ Page Title="" Language="C#" MasterPageFile="~/Home.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="ASPProjectLuminar.Home1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
     <div class="text-center">
        <h1 class="display-5 fw-bold">Welcome to MyEcommerce Portal</h1>
        <p class="lead text-muted">Your one-stop dashboard for managing products and categories.</p>
        <hr />
        <a href="~/Admin/AddCategory.aspx" class="btn btn-primary">Go to Admin Panel</a>
    </div>
</asp:Content>
