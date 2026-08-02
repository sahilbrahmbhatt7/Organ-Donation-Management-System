<%@ Page Title="" Language="VB" MasterPageFile="~/home.master" AutoEventWireup="false" CodeFile="patient.aspx.vb" Inherits="signup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script>
        function letters(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if ((charCode >= 65 && charCode <= 90) || (charCode >= 97 && charCode <= 122) || charCode == 32 || charCode == 46)
                return true;
            else {
                //alert("Please Enter valid input");
                return false;
            }
        }
        function contact(evt, value) {
            var cno = document.getElementById("TextBox5").value;
            var charCode = (evt.which) ? evt.which : event.keyCode
            if ((charCode >= 47 && charCode <= 57)) {

                //alert("Please Enter valid input " + cno.length);
                if (cno.length <= 9) {
                    // alert("Length " + cno.length);
                    return true;

                }
                else
                    return false;
            }
            else {

                return false;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder1">
    
    <div class="row">
       
        <div class="col-sm-6">
            <img  class="img-fluid " src="img/21.jpg" />
        </div>
       
        <div class="col-sm-4">
             <div class=" col-sm-12">
            <h4 style="text-align:center;">Patient Details</h4>
        </div>
            
            <div class="row">
                
            <div class="col-sm-4 mb-2">
                <label class="control-label">
                Patient Name
                </label>
                </div>
            <div class="col-sm-8 mb-2">
                    
                    <asp:TextBox required onkeypress="return letters(event)" class="form-control" ID="TextBox1" runat="server"></asp:TextBox>
                </div>
           
           
            <div class="col-sm-4 mb-2">
                <label class="control-label">
                Age
                </label>
                </div>
            <div class="col-sm-8 mb-2">
                    
                    <asp:TextBox required class="form-control" ID="TextBox2" runat="server" TextMode="Number"></asp:TextBox>
                </div>
            
            <div class="col-sm-4 mb-2">
                <label class="control-label">
                Gender
                </label>
               </div>
            <div class="col-sm-8 mb-2">
                    
                <asp:DropDownList CssClass="form-select" ID="DropDownList1" runat="server">
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>
                </asp:DropDownList>
                </div>
           <div class="col-sm-4 mb-2">
                <label class="control-label">
                Address
                </label>
               </div>
            <div class="col-sm-8 mb-2">
                    
                    <asp:TextBox required class="form-control" ID="TextBox3" runat="server" TextMode="MultiLine"></asp:TextBox>
                </div>
            <div class="col-sm-4 mb-2">
                <label class="control-label">
                Blood Group
                </label>
                </div>
            <div class="col-sm-8 mb-2">
                   
                <asp:DropDownList CssClass="form-select" ID="DropDownList2" runat="server">
                    <asp:ListItem>O+</asp:ListItem>
                    <asp:ListItem>O-</asp:ListItem>
                    <asp:ListItem>A+</asp:ListItem>
                    <asp:ListItem>A-</asp:ListItem>
                    <asp:ListItem>B+</asp:ListItem>
                    <asp:ListItem>B-</asp:ListItem>
                    <asp:ListItem>AB+</asp:ListItem>
                    <asp:ListItem>AB-</asp:ListItem>
                </asp:DropDownList>
                </div>
            <div class="col-sm-4 mb-2">
                <label class="control-label">
                E-Mail ID
                </label>
                </div>
            <div class="col-sm-8 mb-2 ">
                <div class="input-group">
                    <span class="input-group-text" id="Span3"><i class="fa-solid fa-at"></i></span>
                    <asp:TextBox required ID="TextBox4"  class="form-control"  runat="server" TextMode="Email"></asp:TextBox>
                </div>
                </div>
            <div class="col-sm-4 mb-2">
                <label class="control-label">
                Contact Number
                </label>
                </div>
             <div class="col-sm-8 mb-2 ">
                <div class="input-group">
                    <span class="input-group-text" id="Span4"><i class="fa-solid fa-square-phone"></i></span>
                    <asp:TextBox required onkeypress="return contact(event)" ClientIDMode="Static" ID="TextBox5"  class="form-control"  runat="server"></asp:TextBox>
                </div>
                 </div>
           <div class="col-sm-4 mb-2">
                <label class="control-label">
                Needed Organ
                </label>
                </div>
            <div class="col-sm-8 mb-2 ">
                <div class="input-group">
                    <span class="input-group-text" id="Span5"><i class="fa-solid fa-lungs"></i></span>
                    <asp:DropDownList CssClass="form-select" ID="DropDownList3" runat="server">
                        <asp:ListItem>Kidney</asp:ListItem>
                        <asp:ListItem>Heart</asp:ListItem>
                        <asp:ListItem>Bladder</asp:ListItem>
                        <asp:ListItem>Eyes</asp:ListItem>
                        <asp:ListItem>Liver</asp:ListItem>
                        <asp:ListItem>All</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
                <div class="col-sm-4 mb-2">
                <label class="control-label">
                Time Required
                </label>
                </div>
            <div class="col-sm-8 mb-2 ">
                <div class="input-group">
                    <span class="input-group-text" id="Span1"><i class="fa-solid fa-clock"></i></span>
                    <asp:TextBox required ID="TextBox6"  class="form-control"  runat="server" TextMode="DateTimeLocal"></asp:TextBox>
                </div>
            </div>
                            <div class="col-sm-4 mb-2"></div>
<div class="col-sm-8 mb-2">
    <div class="form-group pt-3 mb-2">
                <asp:Button ID="Button1" CssClass="btn btn-success shadow-none"  runat="server" Text="Update" />
            </div>
</div>
        </div>
    </div>

    </div>
       
</asp:Content>


