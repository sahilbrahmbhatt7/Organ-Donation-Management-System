<%@ Page Title="" Language="VB" MasterPageFile="~/admin.master" AutoEventWireup="false" CodeFile="reciepient.aspx.vb" Inherits="reciepient" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <div class="card mb-12">
        <div class="card-header"><strong>Recipient Concern</strong></div>
        <div class="row p-2">
            <div class="col-sm-6">
                <div class="row">
                    <div class="col-sm-4 mb-2">
                        Name of Recipient
                    </div>
 <div class="col-sm-8 mb-2">
     <asp:TextBox ID="TextBox1" CssClass="form-control" runat="server"></asp:TextBox>
                    </div>
<div class="col-sm-4 mb-2">
                        Age
                    </div>
 <div class="col-sm-8 mb-2">
     <asp:DropDownList ID="DropDownList1" CssClass="form-select" runat="server">
         <asp:ListItem>1-20</asp:ListItem>
         <asp:ListItem>21-40</asp:ListItem>
         <asp:ListItem>41-60</asp:ListItem>
         <asp:ListItem>Above</asp:ListItem>
     </asp:DropDownList>
                    </div>
<div class="col-sm-4 mb-2">
                        Gender
                    </div>
 <div class="col-sm-8 mb-2">
     <asp:DropDownList ID="DropDownList2" CssClass="form-select" runat="server">
         <asp:ListItem>Male</asp:ListItem>
         <asp:ListItem>Female</asp:ListItem>
        
     </asp:DropDownList>
                    </div>
<div class="col-sm-4 mb-2">
                        Any Relevant Disease
                    </div>
 <div class="col-sm-8 mb-2">
     <asp:DropDownList ID="DropDownList3" CssClass="form-select" runat="server">
         <asp:ListItem>Yes</asp:ListItem>
         <asp:ListItem>No</asp:ListItem>
         
     </asp:DropDownList>
                    </div>
<div class="col-sm-4 mb-2">
                        Genitic Disease
                    </div>
 <div class="col-sm-8 mb-2">
     <asp:DropDownList ID="DropDownList4" CssClass="form-select" runat="server">
         <asp:ListItem>BP</asp:ListItem>
         <asp:ListItem>Sugar</asp:ListItem>
     
         <asp:ListItem>Migrane</asp:ListItem>
     </asp:DropDownList>
                    </div>

<div class="col-sm-4 mb-2">
                      
                    </div>
 <div class="col-sm-8 mb-2">
     <asp:Button ID="Button1" CssClass="btn-success btn" runat="server" Text="Save" />
                    </div>
                </div>
            </div>
            <div class="col-sm-6">
            </div>

        </div>
    </div>
</asp:Content>
