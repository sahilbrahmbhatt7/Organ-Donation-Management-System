<%@ Page Title="" Language="VB" MasterPageFile="~/admin.master" AutoEventWireup="false" CodeFile="search_patient.aspx.vb" Inherits="search_patient" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder1">
             <div class="card mb-12">
            <div class="card-header"><strong>Search Patient Details</strong></div>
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
                                <th>Patient Name</th>
                                <th>Age</th>
                                <th>Gender</th>
                                <th>Address</th>
                                <th>Blood Group</th>
                                <th>E-Mail ID</th>
                                <th>Contact No</th>
                                <th>Needed Organ</th>
                                <th>Date/Time</th>
                          <th>Status</th>
                          
                            </tr>
                        </thead>
                </HeaderTemplate>
                <ItemTemplate>
                    <tbody>
                        <tr>
                            <td>
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("id")%>'></asp:Label></td>
                            <td><asp:Label ID="Label2" CssClass="ccc" runat="server" Text='<%# Eval("pname")%>'></asp:Label></td>
                           
                            <td><%# Eval("age")%></td>
                            <td><%# Eval("gender")%></td>
                            <td><%# Eval("addr")%></td>
<td><%# Eval("bgroup")%></td>
<td><%# Eval("email")%></td>
<td><%# Eval("cno")%></td>
<td><%# Eval("need")%></td>
<td><%# Eval("tm")%></td>
                    <td><%# If(Eval("st").ToString() = "Donated", "<b  style=color:green;><i class='fa-solid fa-circle'></i></b>", "<b style=color:red;><i class='fa-solid fa-circle'></i></b>")%> </td>
                  
                            
                        </tr>
                    </tbody>


                </ItemTemplate>

            </asp:Repeater>
            </table>
                   </div>
                  </div>
</asp:Content>


