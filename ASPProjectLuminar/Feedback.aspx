<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="ASPProjectLuminar.Feedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>Give Your Feedback</h2>

    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>

    <br /><br />

    <asp:Label ID="lblFeedback" runat="server" Text="Enter Your Message:"></asp:Label>
    <br />

    <asp:TextBox ID="txtFeedback" runat="server" TextMode="MultiLine" Rows="5" Columns="40"></asp:TextBox>
    <br /><br />

    <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" OnClick="btnSubmit_Click" />
</asp:Content>
