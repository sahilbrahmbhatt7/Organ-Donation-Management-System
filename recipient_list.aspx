<%@ Page Title="" Language="VB" MasterPageFile="~/admin.master" AutoEventWireup="false" CodeFile="recipient_list.aspx.vb" Inherits="recipient_list" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder1">
               <div class="card mb-12">
            <div class="card-header"><strong>Recipient Details</strong></div>
                   <div class="table-responsive">
                 <asp:Repeater ID="Repeater1" runat="server">

                <HeaderTemplate>
                    
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name of Recipient</th>
                                <th>Age</th>
                                <th>Gender</th>
                                <th>Any Relevant Disease</th>
                                <th>Genitic Disease</th>
                                
                            </tr>
                        </thead>
                </HeaderTemplate>
                <ItemTemplate>
                    <tbody>
                        <tr>
                            <td>
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("id")%>'></asp:Label></td>
                            <td><asp:Label ID="Label2" CssClass="ccc" runat="server" Text='<%# Eval("op1")%>'></asp:Label></td>
                           
                            <td><%# Eval("op2")%></td>
                            <td><%# Eval("op3")%></td>
                            <td><%# Eval("op4")%></td>
<td><%# Eval("op5")%></td>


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


