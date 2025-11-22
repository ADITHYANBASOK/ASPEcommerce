<%@ Page Title="" Language="C#" MasterPageFile="~/Home.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ASPProjectLuminar.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card shadow p-4">
                    <h4 class="text-center mb-4"> Login</h4>
<%--                    🔐--%>

                    <div class="mb-3">
                        <label for="txtUsername" class="form-label">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
                        <asp:RequiredFieldValidator 
        ID="rfvUsername" 
        runat="server" 
        ControlToValidate="txtUsername" 
        ErrorMessage="Username is required!" 
        CssClass="text-danger">
    </asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <label for="txtPassword" class="form-label">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                        <asp:RequiredFieldValidator 
        ID="rfvPassword" 
        runat="server" 
        ControlToValidate="txtPassword" 
        ErrorMessage="Password is required!" 
        CssClass="text-danger">
    </asp:RequiredFieldValidator>
                    </div>

                    <div class="d-grid mb-3">
                        <asp:Button ID="btnLogin" runat="server" CssClass="btn btn-primary" Text="Login" OnClick="btnLogin_Click" />
                    </div>

                    <asp:Label ID="lblMessage" runat="server" CssClass="text-danger text-center d-block"></asp:Label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
