Imports System.Data.SqlClient
Imports System.Configuration

Partial Class donor
    Inherits System.Web.UI.Page

    Protected Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click

        Try
            Dim connectionString As String = ConfigurationManager.ConnectionStrings("ConString").ConnectionString

            Using db As New SqlConnection(connectionString)

                db.Open()

                Dim query As String = "INSERT INTO donor(dname,age,gender,addr,bgroup,email,cno,organ,death,st) VALUES(@dname,@age,@gender,@addr,@bgroup,@email,@cno,@organ,@death,@st)"

                Using cmd As New SqlCommand(query, db)

                    cmd.Parameters.AddWithValue("@dname", TextBox1.Text)
                    cmd.Parameters.AddWithValue("@age", TextBox2.Text)
                    cmd.Parameters.AddWithValue("@gender", DropDownList1.SelectedValue)
                    cmd.Parameters.AddWithValue("@addr", TextBox3.Text)
                    cmd.Parameters.AddWithValue("@bgroup", DropDownList2.SelectedValue)
                    cmd.Parameters.AddWithValue("@email", TextBox4.Text)
                    cmd.Parameters.AddWithValue("@cno", TextBox5.Text)
                    cmd.Parameters.AddWithValue("@organ", DropDownList3.SelectedValue)
                    cmd.Parameters.AddWithValue("@death", TextBox6.Text)
                    cmd.Parameters.AddWithValue("@st", "IN")

                    cmd.ExecuteNonQuery()

                End Using

            End Using

            Response.Write("<script>alert('Donor Details Submitted Successfully');</script>")

        Catch ex As Exception
            Response.Write("<script>alert('" & ex.Message.Replace("'", "") & "');</script>")
        End Try

    End Sub

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

    End Sub

End Class