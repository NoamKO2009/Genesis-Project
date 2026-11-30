using System;
using System.Data.OleDb;

namespace NoamProjrct
{
    // דף "ההזמנות שלי": משתמש מחובר רואה רק את הטיסות שהוא הזמין
    public partial class MyBookings : System.Web.UI.Page
    {
        // ===== Page_Load =====
        // מה עושה: בודקת שהמשתמש מחובר, ובכניסה הראשונה טוענת את ההזמנות שלו.
        // מאיפה המידע: Session["LoggedUser"] (נשמר בדף ההתחברות).
        // מטרה: שרק משתמש מחובר יוכל להיכנס לדף.
        protected void Page_Load(object sender, EventArgs e)
        {
            // אם לא מחובר - מעבירים להתחברות
            if (Session["LoggedUser"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                litUsername.Text = Session["LoggedUser"].ToString();
                LoadMyBookings();
            }
        }

        // ===== LoadMyBookings =====
        // מה עושה: שולפת את כל ההזמנות של המשתמש המחובר ומציגה אותן בטבלה, ומחשבת סיכום (הזמנות, נוסעים, נקודות).
        // מאיפה המידע: שם המשתמש מ-Session["LoggedUser"], וההזמנות מטבלת Bookings (העמודה MyUsername).
        // מטרה: שכל משתמש יראה רק את הטיסות שהוא הזמין.
        private void LoadMyBookings()
        {
            string username = Session["LoggedUser"].ToString();

            OleDbConnection Con1 = new OleDbConnection();
            Con1.ConnectionString = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + Server.MapPath("") + "\\usersdb.accdb";
            Con1.Open();

            // רק ההזמנות של המשתמש המחובר
            string sql = "SELECT FlightNumber, BookingDate, PassengerName, PassengerPhone, FlightClass, Passengers, Points FROM Bookings WHERE MyUsername = '" + username + "';";
            OleDbCommand cmd = new OleDbCommand(sql, Con1);
            OleDbDataReader Dr = cmd.ExecuteReader();

            if (Dr.HasRows)
            {
                GridView1.DataSource = Dr;
                GridView1.DataBind();
                Dr.Close();

                // סיכום: כמה הזמנות, כמה נוסעים וכמה נקודות בסך הכול
                string sqlCount = "SELECT COUNT(*) FROM Bookings WHERE MyUsername = '" + username + "';";
                OleDbCommand cmdCount = new OleDbCommand(sqlCount, Con1);
                litCount.Text = cmdCount.ExecuteScalar().ToString();

                string sqlPassengers = "SELECT SUM(Passengers) FROM Bookings WHERE MyUsername = '" + username + "';";
                OleDbCommand cmdPassengers = new OleDbCommand(sqlPassengers, Con1);
                litPassengers.Text = cmdPassengers.ExecuteScalar().ToString();

                string sqlPoints = "SELECT SUM(Points) FROM Bookings WHERE MyUsername = '" + username + "';";
                OleDbCommand cmdPoints = new OleDbCommand(sqlPoints, Con1);
                litPoints.Text = Convert.ToInt32(cmdPoints.ExecuteScalar()).ToString("N0");
            }
            else
            {
                // אין הזמנות - מסתירים את הסיכום ומציגים הודעה
                Dr.Close();
                pnlStats.Visible = false;
                pnlEmpty.Visible = true;
            }

            Con1.Close();
        }
    }
}
