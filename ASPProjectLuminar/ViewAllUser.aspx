<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ViewAllUser.aspx.cs" Inherits="ASPProjectLuminar.ViewAllUser" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .table-container {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }
        .status-badge {
            padding: 5px 10px;
            font-size: 0.8rem;
            border-radius: 5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <h2 class="mb-4">All Users</h2>

    <div class="table-container">

        <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" 
            CssClass="table table-bordered table-striped"
            OnRowCommand="gvUsers_RowCommand">

            <Columns>

                <asp:BoundField DataField="User_Id" HeaderText="User ID" />

                <asp:BoundField DataField="U_Name" HeaderText="Name" />

                <asp:BoundField DataField="U_Email" HeaderText="Email" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <%# Eval("Status").ToString() == "active" 
                            ? "<span class='badge bg-success status-badge'>Active</span>"
                            : "<span class='badge bg-danger status-badge'>Inactive</span>" %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>

                        <%-- BUTTON FOR ACTIVE USER -> SHOW BLOCK --%>
                        <asp:Button ID="btnBlock" runat="server" Text="Block"
                            CssClass="btn btn-danger btn-sm"
                            CommandName="BlockUser"
                            Visible='<%# Eval("Status").ToString() == "active" %>'
                            CommandArgument='<%# Eval("User_Id") %>' />

                        <%-- BUTTON FOR INACTIVE USER -> SHOW ACTIVATE --%>
                        <asp:Button ID="btnActivate" runat="server" Text="Activate"
                            CssClass="btn btn-success btn-sm"
                            CommandName="ActivateUser"
                            Visible='<%# Eval("Status").ToString() == "inactive" %>'
                            CommandArgument='<%# Eval("User_Id") %>' />

                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>

    </div>
</asp:Content>
