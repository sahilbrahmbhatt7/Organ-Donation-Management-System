Imports System.Net
Imports System.Net.Mail
Imports System.Data.SqlClient
Imports System.Data
Partial Class donote_process
    Inherits System.Web.UI.Page
    Dim connectionString As String = ConfigurationManager.ConnectionStrings("ConString").ConnectionString
    Dim db As New SqlConnection(connectionString)
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        db.Open()
        If Page.IsPostBack = False Then
            display()
        End If
    End Sub
    Protected Sub Repeater1_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles Repeater1.ItemCommand
        Dim s As String
        Try
            Dim id As String = e.CommandArgument
            Dim t1 As Label

            t1 = e.Item.FindControl("Label1")
            Session("did") = t1.Text
            s = "select * from donor where id=" & Session("did")

            Dim cmd2 As New SqlCommand(s, db)
            Dim r As SqlDataReader = cmd2.ExecuteReader

            If r.Read Then
                Dim MyMailMessage As New MailMessage()
                MyMailMessage.From = New MailAddress("itechsoft2020@gmail.com")
                MyMailMessage.To.Add(New MailAddress(Session("email").ToString)) 'Session("email").ToString
                MyMailMessage.Subject = "Organ Donate"
                MyMailMessage.IsBodyHtml = True
                MyMailMessage.Body = "<h3 style='color:red; text-align:center'>Donor Details</h3><table><tr>  <th>Donor Name</th><td>" & r(1) & "</td></tr> <tr><th>Age</th><td>" & r(2) & "</td></tr><tr><th>Gender</th><td>" & r(3) & "</td></tr><tr><th>Address</th><td>" & r(4) & "</td></tr><tr><th>Blood Group</th><td><mark>" & r(5) & "</mark></td></tr><tr><th>E-Mail ID</th><td>" & r(6) & "</td></tr><tr><th>Contact No</th><td><mark>" & r(7) & "</mark></td></tr><tr><th>Donate Organ</th><td><mark>" & r(8) & "</mark></td></tr><tr><th>Causes of Death</th><td>" & r(9) & "</td></tr></table>"
                Dim SmtpServer As New SmtpClient()
                SmtpServer.UseDefaultCredentials = False
                SmtpServer.Credentials = New System.Net.NetworkCredential("itechsoft2020@gmail.com", "puzlfkvmukjfrbsz")
                SmtpServer.Port = 587
                SmtpServer.Host = "smtp.gmail.com"
                SmtpServer.EnableSsl = True

                SmtpServer.Send(MyMailMessage)
                MyMailMessage.Dispose()
            End If


            Select Case e.CommandName
                Case ("process")

                    s = "update patient set st='Donated' where id=" & Session("pid")

                    Dim cmd As New SqlCommand(s, db)
                    cmd.ExecuteNonQuery()
                    s = "update donor set st='OUT' where id=" & Session("did")
                    Dim cmd1 As New SqlCommand(s, db)
                    cmd1.ExecuteNonQuery()

                    Response.Write("<script LANGUAGE='JavaScript'>alert('Donor Donate Organ to Patient Successfully')</script>")

            End Select
        Catch ex As Exception
            MsgBox(ex.Message)
        End Try
    End Sub
    Public Sub display()
        Dim s As String

        s = "select * from donor where organ='" & Session("organ") & "' and st='IN'"

        Dim adp As New SqlDataAdapter(s, db)
        Dim ds As New DataSet
        'Dim cmd As OleDbCommand

        adp.Fill(ds, "donor")
        Repeater1.DataSource = ds.Tables("donor")
        Repeater1.DataBind()
    End Sub
   
End Class
