<%@ Page Title="" Language="VB" MasterPageFile="~/admin.master" AutoEventWireup="false" CodeFile="donated_patient_list.aspx.vb" Inherits="donated_patient_list" %>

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
<td><asp:Label ID="Label4" runat="server" Text='<%# Eval("email")%>'></asp:Label></td>  

<td><%# Eval("cno")%></td>
      <td><asp:Label ID="Label3" runat="server" Text='<%# Eval("need")%>'></asp:Label></td>                      

<td><%# Eval("tm")%></td>

                            <td>
                                <asp:LinkButton ID="LinkButton2" CommandName="process" CommandArgument='<%# Eval("id")%>' Text="" runat="server" ForeColor="green" Font-Size="18" EnableViewState="False" Enabled="False">
    <i class="fa-solid fa-hand-holding-medical"></i>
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


