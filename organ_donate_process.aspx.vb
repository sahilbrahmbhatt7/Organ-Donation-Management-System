
Imports System.Data.SqlClient
Imports System.Data
Partial Class organ_donate_process
    Inherits System.Web.UI.Page
    Dim connectionString As String = ConfigurationManager.ConnectionStrings("ConString").ConnectionString
    Dim db As New SqlConnection(connectionString)
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        db.Open()

        display()


    End Sub
    Protected Sub Repeater1_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles Repeater1.ItemCommand
        Dim id As String = e.CommandArgument
        Dim t1, t2, t4 As Label
        Dim s As String
        t1 = e.Item.FindControl("Label1")
        t2 = e.Item.FindControl("Label3")
        t4 = e.Item.FindControl("Label4")

        Select Case e.CommandName
            Case ("process")
                Session("pid") = t1.Text
                Session("organ") = t2.Text
                Session("email") = t4.Text
                Response.Redirect("donate_process.aspx")


        End Select
        display()

    End Sub
    Public Sub display()
        Dim s As String

        s = "select * from patient where st='Not Donated'"

        Dim adp As New SqlDataAdapter(s, db)
        Dim ds As New DataSet
        'Dim cmd As OleDbCommand

        adp.Fill(ds, "patient")
        Repeater1.DataSource = ds.Tables("patient")
        Repeater1.DataBind()
    End Sub

End Class
