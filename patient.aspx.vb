Imports System.Data.SqlClient
Imports System.Data
Partial Class signup
    Inherits System.Web.UI.Page
    Dim connectionString As String = ConfigurationManager.ConnectionStrings("ConString").ConnectionString
    Dim db As New SqlConnection(connectionString)
    Protected Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click
        Dim s As String
        s = "insert into patient (pname,age,gender,addr,bgroup,email,cno,need,tm,st) values('" & TextBox1.Text & "','" & TextBox2.Text & "','" & DropDownList1.Text & "','" & TextBox3.Text & "','" & DropDownList2.Text & "','" & TextBox4.Text & "','" & TextBox5.Text & "','" & DropDownList3.Text & "','" & TextBox6.Text & "','Not Donated')"
        Dim cmd As New SqlCommand(s, db)
        cmd.ExecuteNonQuery()
        Response.Write("<script LANGUAGE='JavaScript' >alert('Patient Detail Submitted Successfully')</script>")
    End Sub

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        db.Open()

    End Sub
End Class
