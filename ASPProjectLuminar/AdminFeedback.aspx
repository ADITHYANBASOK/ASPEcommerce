<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminFeedback.aspx.cs" Inherits="ASPProjectLuminar.AdminFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
        .table-container {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .reply-btn {
            background-color: #0d6efd;
            color: #fff;
        }

        .reply-btn:hover {
            background-color: #0a58ca;
        }

        .status-badge {
            font-size: 0.8rem;
            padding: 5px 10px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <h2 class="mb-4">User Feedback</h2>

    <!-- Feedback Table -->
    <div class="table-container">

        <asp:GridView ID="gvFeedback" runat="server" CssClass="table table-striped table-bordered"
            AutoGenerateColumns="False" OnRowCommand="gvFeedback_RowCommand">
            <Columns>

                <asp:BoundField DataField="FeedbackId" HeaderText="ID" />

                <asp:BoundField DataField="UserId" HeaderText="User ID" />

                <asp:BoundField DataField="Message" HeaderText="Feedback Message" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <%# Convert.ToInt32(Eval("FeedbackStatus")) == 0 
                            ? "<span class='badge bg-warning status-badge'>Pending</span>" 
                            : "<span class='badge bg-success status-badge'>Replied</span>" %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="FeedbackDate" HeaderText="Date" DataFormatString="{0:dd-MM-yyyy}" />

                <asp:TemplateField HeaderText="Reply">
                    <ItemTemplate>
                        <asp:Button ID="btnReply" runat="server" Text="Reply"
                            CssClass="btn reply-btn btn-sm"
                            CommandName="Reply"
                            CommandArgument='<%# Eval("FeedbackId") + "," + Eval("UserId") %>' />
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>

    </div>

    <!-- MODAL Popup for Reply -->
    <div class="modal fade" id="replyModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">Reply to Feedback</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <asp:HiddenField ID="hfFeedbackId" runat="server" />
                    <asp:HiddenField ID="hfUserId" runat="server" />

                    <label>Enter Reply Message:</label>
                    <asp:TextBox ID="txtReply" runat="server" TextMode="MultiLine"
                        CssClass="form-control" Rows="5"></asp:TextBox>
                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnSendReply" runat="server" Text="Send Reply"
                        CssClass="btn btn-primary" OnClick="btnSendReply_Click" />

                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>

            </div>
        </div>
    </div>
</asp:Content>
