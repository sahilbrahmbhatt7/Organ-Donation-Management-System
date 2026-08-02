

Imports System.Data.SqlClient
Imports System.Data
Partial Class recipient_list
    Inherits System.Web.UI.Page
    Dim connectionString As String = ConfigurationManager.ConnectionStrings("ConString").ConnectionString
    Dim db As New SqlConnection(connectionString)
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        db.Open()

        display()


    End Sub
    Protected Sub Repeater1_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles Repeater1.ItemCommand
        Dim id As String = e.CommandArgument
        Dim t1 As Label
        Dim s As String
        t1 = e.Item.FindControl("Label1")
        Select Case e.CommandName
            Case ("delete")
                Session("pid") = t1.Text
                s = "delete from recipient where id=" & t1.Text
                Dim cmd As New SqlCommand(s, db)
                cmd.ExecuteNonQuery()
                Response.Write("<script LANGUAGE='JavaScript'>alert('Recipient Deleted Successfully')</script>")

        End Select
        display()

    End Sub
    Public Sub display()
        Dim s As String

        s = "select * from recipient"

        Dim adp As New SqlDataAdapter(s, db)
        Dim ds As New DataSet
        'Dim cmd As OleDbCommand

        adp.Fill(ds, "recipient")
        Repeater1.DataSource = ds.Tables("recipient")
        Repeater1.DataBind()
    End Sub

End Class
