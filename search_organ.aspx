<%@ Page Title="" Language="VB" MasterPageFile="~/admin.master" AutoEventWireup="false" CodeFile="search_organ.aspx.vb" Inherits="search_organ" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder1">
             <div class="card mb-12">
            <div class="card-header"><strong>Search Donor Details</strong></div>
                 <div class="row p-3">
            <div class="col-sm-6">
                <div class="row pt-3">
                    <div class="col-sm-4">
                        Select Organ
                    </div>
                    <div class="col-sm-6">
                        <asp:DropDownList ID="DropDownList1" CssClass="form-select" runat="server">
                            <asp:ListItem>Kidney</asp:ListItem>
                        <asp:ListItem>Heart</asp:ListItem>
                        <asp:ListItem>Bladder</asp:ListItem>
                        <asp:ListItem>Eyes</asp:ListItem>
                        <asp:ListItem>Liver</asp:ListItem>
                        <asp:ListItem>All</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-2">
                        <asp:Button ID="Button1" runat="server" CssClass="btn-success btn" Text="Search" />
                    </div>
                </div>
            </div>
        </div>
        <hr />
                   <div class="table-responsive">
                 <asp:Repeater ID="Repeater1" runat="server">

                <HeaderTemplate>
                    
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Donor Name</th>
                                <th>Age</th>
                                <th>Gender</th>
                                <th>Address</th>
                                <th>Blood Group</th>
                                <th>E-Mail ID</th>
                                <th>Contact No</th>
                                <th>Donate Organ</th>
                                <th>Causes of Death</th>
                          <th>Status</th>
                          
                            </tr>
                        </thead>
                </HeaderTemplate>
                <ItemTemplate>
                    <tbody>
                        <tr>
                            <td>
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("id")%>'></asp:Label></td>
                            <td><asp:Label ID="Label2" CssClass="ccc" runat="server" Text='<%# Eval("dname")%>'></asp:Label></td>
                           
                            <td><%# Eval("age")%></td>
                            <td><%# Eval("gender")%></td>
                            <td><%# Eval("addr")%></td>
<td><%# Eval("bgroup")%></td>
<td><%# Eval("email")%></td>
<td><%# Eval("cno")%></td>
<td><%# Eval("organ")%></td>
<td><%# Eval("death")%></td>
<td><%# Eval("st")%></td>
<td><%# If(Eval("st").ToString() = "IN", "<b  style=color:green; font-size:30px;><i class='fa-solid fa-circle-left'></i></b>", "<b style=color:red;font-size: 40px;><i class='fa-solid fa-circle-right'></i></b>")%> </td>
                  
                           
                            <td>
                                <asp:LinkButton ID="LinkButton2" CommandName="delete" CommandArgument='<%# Eval("id")%>' Text="" runat="server" ForeColor="red" Font-Size="18">
    <i class="fa-solid fa-trash-can"></i>
                                </asp:LinkButton>
                            </td>

                        </tr>
                    </tbody>


                </ItemTemplate>

            </asp:Repeater>
            </table>
                   </div>
                  </div>
</asp:Content>


