<%@ Page Title="" Language="VB" MasterPageFile="~/admin.master" AutoEventWireup="false" CodeFile="patient_details.aspx.vb" Inherits="patient_details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder1">
               <div class="card mb-12">
            <div class="card-header"><strong>Patient Details</strong></div>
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
                                <th>Time Required</th>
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
<td><%# Eval("st")%></td>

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


