<%@ Page Title="" Language="C#" MasterPageFile="~/Home.Master" AutoEventWireup="true" CodeBehind="UserRegistration.aspx.cs" Inherits="ASPProjectLuminar.UserRegistration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
     <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow p-4">
                    <h3 class="text-center mb-4">User Registration</h3>

                    <!-- ✅ Validation Summary -->
                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
                        CssClass="text-danger mb-3" 
                        HeaderText="Please fix the following errors:" />

                    <!-- ✅ Full Name -->
                    <div class="mb-3">
                        <label for="txtName" class="form-label">Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server"
                            ControlToValidate="txtName"
                            ErrorMessage="Name is required."
                            CssClass="text-danger" />
                    </div>

                    <!-- ✅ Email -->
                    <div class="mb-3">
                        <label for="txtEmail" class="form-label">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter your email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required."
                            CssClass="text-danger" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Enter a valid email address."
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                            CssClass="text-danger" />
                    </div>

                    <!-- ✅ Phone -->
                    <div class="mb-3">
                        <label for="txtPhone" class="form-label">Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter phone number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                            ControlToValidate="txtPhone"
                            ErrorMessage="Phone number is required."
                            CssClass="text-danger" />
                        <asp:RegularExpressionValidator ID="revPhone" runat="server"
                            ControlToValidate="txtPhone"
                            ErrorMessage="Enter a valid 10-digit phone number."
                            ValidationExpression="^[6-9]\d{9}$"
                            CssClass="text-danger" />
                    </div>

                    <!-- ✅ Photo -->
                    <div class="mb-3">
                        <label for="fuPhoto" class="form-label">Upload Photo</label>
                        <asp:FileUpload ID="fuPhoto" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvPhoto" runat="server"
                            ControlToValidate="fuPhoto"
                            InitialValue=""
                            ErrorMessage="Please upload a photo."
                            CssClass="text-danger" />
                    </div>

                    <!-- ✅ Address -->
                    <div class="mb-3">
                        <label for="txtAddress" class="form-label">Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter your address"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAddress" runat="server"
                            ControlToValidate="txtAddress"
                            ErrorMessage="Address is required."
                            CssClass="text-danger" />
                    </div>

                    <!-- ✅ Pincode -->
                    <div class="mb-3">
                        <label for="txtPincode" class="form-label">Pincode</label>
                        <asp:TextBox ID="txtPincode" runat="server" CssClass="form-control" placeholder="Enter your area pincode"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPincode" runat="server"
                            ControlToValidate="txtPincode"
                            ErrorMessage="Pincode is required."
                            CssClass="text-danger" />
                        <asp:RegularExpressionValidator ID="revPincode" runat="server"
                            ControlToValidate="txtPincode"
                            ErrorMessage="Enter a valid 6-digit pincode."
                            ValidationExpression="^\d{6}$"
                            CssClass="text-danger" />
                    </div>

                    <!-- ✅ Username -->
                    <div class="mb-3">
                        <label for="txtUsername" class="form-label">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUsername" runat="server"
                            ControlToValidate="txtUsername"
                            ErrorMessage="Username is required."
                            CssClass="text-danger" />
                    </div>

                    <!-- ✅ Password -->
                    <div class="mb-3">
                        <label for="txtPassword" class="form-label">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required."
                            CssClass="text-danger" />
                        <asp:RegularExpressionValidator ID="revPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password must be at least 6 characters long."
                            ValidationExpression=".{6,}"
                            CssClass="text-danger" />
                    </div>

                    <!-- ✅ Button -->
                    <div class="text-center">
                        <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-primary px-4" Text="Register" OnClick="btnRegister_Click" />
                    </div>

                    <asp:Label ID="lblMessage" runat="server" CssClass="text-success fw-bold d-block mt-3 text-center"></asp:Label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
