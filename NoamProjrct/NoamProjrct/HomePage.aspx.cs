using System;
using System.Data.OleDb;
using System.Web.UI.WebControls;

namespace NoamProjrct
{
    // דף הבית: ברכה למשתמש, טופס חיפוש טיסות וכפתורי ניהול למנהל
    public partial class HomePage : System.Web.UI.Page
    {
        // ===== Page_Load =====
        // מה עושה: מציג או מסתיר כפתורים לפי מצב המשתמש (אורח / מחובר / מנהל) וטוען את רשימות המוצא והיעד.
        // מאיפה המידע: Session["LoggedUser"] (נשמר בדף ההתחברות), ופונקציות IsUserAdmin ו-LoadUserStats.
        // מטרה: שכל משתמש יראה רק את מה שמתאים לו.
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["LoggedUser"] != null)
                {
                    litWelcome.Text = "שלום, <b>" + Session["LoggedUser"].ToString() + "</b>.";
                    BtnLogin.Visible = false;
                    BtnRegister.Visible = false;
                    BtnLogout.Visible = true;
                    BtnUpdate.Visible = true;

                    // מציג את כפתור החיפוש ומסתיר את הודעת הדרישה להתחברות
                    BtnSearch.Visible = true;
                    pnlLoginRequired.Visible = false;
                    // "ההזמנות שלי" - רק למשתמש רגיל (למנהל יש דף הזמנות משלו)
                    BtnMyBookings.Visible = !IsUserAdmin();

                    // הצגת כפתורי הניהול רק אם המשתמש הוא מנהל
                    BtnAdminShowUsers.Visible = IsUserAdmin();
                    BtnAdminPanel.Visible = IsUserAdmin();
                    BtnBookings.Visible = IsUserAdmin();
                    BtnUpdateTables.Visible = IsUserAdmin();

                    LoadUserStats();
                }
                else
                {
                    litWelcome.Text = "שלום אורח! אנא התחבר או הירשם למערכת.";
                    BtnLogin.Visible = true;
                    BtnRegister.Visible = true;
                    BtnLogout.Visible = false;
                    BtnUpdate.Visible = false;
                    BtnAdminPanel.Visible = false;
                    BtnAdminShowUsers.Visible = false;
                    BtnBookings.Visible = false;
                    BtnUpdateTables.Visible = false;
                    pnlUserStats.Visible = false;
                    BtnMyBookings.Visible = false;

                    // מסתיר את כפתור החיפוש ומציג הודעה שעליך להתחבר
                    BtnSearch.Visible = false;
                    pnlLoginRequired.Visible = true;
                }

                LoadDropdowns();
            }
        }

        // ===== LoadUserStats =====
        // מה עושה: שולפת את רמת ה-Elite ואת כמות הנקודות של המשתמש ומציגה אותן בראש הדף.
        // מאיפה המידע: שם המשתמש מ-Session["LoggedUser"], והנתונים מטבלת Users במסד.
        // מטרה: להראות למשתמש כמה נקודות צבר מההזמנות שלו.
        private void LoadUserStats()
        {
            string username = Session["LoggedUser"].ToString();

            OleDbConnection Con1 = new OleDbConnection();
            Con1.ConnectionString = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + Server.MapPath("") + "\\usersdb.accdb";
            Con1.Open();

            string sql = "SELECT MyEliteTier, MyElitePoints FROM Users WHERE Username = '" + username + "';";
            OleDbCommand cmd = new OleDbCommand(sql, Con1);
            OleDbDataReader Dr = cmd.ExecuteReader();

            if (Dr.Read())
            {
                litTier.Text = Dr["MyEliteTier"].ToString();
                litPoints.Text = Dr["MyElitePoints"].ToString();
            }

            Dr.Close();
            Con1.Close();

            pnlUserStats.Visible = true;
        }

        // ===== IsUserAdmin =====
        // מה עושה: בודקת האם המשתמש המחובר הוא מנהל. מחזירה true או false.
        // מאיפה המידע: שם המשתמש מ-Session["LoggedUser"], והעמודה MyIsAdmin בטבלת Users.
        // מטרה: להציג את כפתורי הניהול (הוספת טיסה, משתמשים, הזמנות) רק למנהל.
        public bool IsUserAdmin()
        {
            if (Session["LoggedUser"] == null)
            {
                return false;
            }

            string username = Session["LoggedUser"].ToString();

            OleDbConnection Con1 = new OleDbConnection();
            Con1.ConnectionString = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + Server.MapPath("") + "\\usersdb.accdb";
            Con1.Open();

            string sql = "SELECT MyIsAdmin FROM Users WHERE Username = '" + username + "';";
            OleDbCommand cmd = new OleDbCommand(sql, Con1);
            OleDbDataReader Dr = cmd.ExecuteReader();

            // העמודה היא טקסט: מנהל מסומן "True". משתמש חדש נשמר עם "0" ולכן הוא לא מנהל
            bool isAdmin = false;
            if (Dr.Read())
            {
                if (Dr["MyIsAdmin"].ToString() == "True")
                {
                    isAdmin = true;
                }
            }

            Dr.Close();
            Con1.Close();

            return isAdmin;
        }

        // ===== LoadDropdowns =====
        // מה עושה: ממלאת את רשימות המוצא והיעד בטופס החיפוש.
        // מאיפה המידע: טבלת OriginDestination במסד.
        // מטרה: שהמשתמש יבחר עיר מרשימה ולא יקליד אותה (כך אין שגיאות כתיב).
        private void LoadDropdowns()
        {
            OleDbConnection Con1 = new OleDbConnection();
            Con1.ConnectionString = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + Server.MapPath("") + "\\usersdb.accdb";
            Con1.Open();

            // מוצא
            string sqlstring1 = "SELECT DISTINCT Origin FROM OriginDestination;";
            OleDbCommand cmd = new OleDbCommand(sqlstring1, Con1);
            OleDbDataReader Dr = cmd.ExecuteReader();

            ddlOrigin.DataSource = Dr;
            ddlOrigin.DataTextField = "Origin";
            ddlOrigin.DataValueField = "Origin";
            ddlOrigin.DataBind();
            Dr.Close();
            ddlOrigin.Items.Insert(0, new ListItem("בחר מוצא...", "0"));

            // יעד
            string sqlstring2 = "SELECT DISTINCT Destination FROM OriginDestination;";
            OleDbCommand cmd1 = new OleDbCommand(sqlstring2, Con1);
            OleDbDataReader Dr1 = cmd1.ExecuteReader();

            ddlDestination.DataSource = Dr1;
            ddlDestination.DataTextField = "Destination";
            ddlDestination.DataValueField = "Destination";
            ddlDestination.DataBind();
            Dr1.Close();

            Con1.Close();

            ddlDestination.Items.Insert(0, new ListItem("בחר יעד...", "0"));
        }

        // ===== BtnSearch_Click =====
        // מה עושה: רצה בלחיצה על "חפש טיסות". בודקת את הטופס, שומרת את החיפוש ב-Session ועוברת לדף הטיסות.
        // מאיפה המידע: מהשדות בטופס (מוצא, יעד, תאריכים, נוסעים).
        // מטרה: להעביר את פרטי החיפוש לדף Flights.aspx.
        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            string origin = ddlOrigin.SelectedValue;
            string destination = ddlDestination.SelectedValue;
            string depDate = txtDepartureDate.Text;
            string retDate = txtReturnDate.Text;
            string passengers = txtPassengers.Text;

            // בדיקה שכל פרטי החיפוש מולאו - אם לא, מציגים הודעה ולא מחפשים
            string error = CheckSearch(origin, destination, depDate, retDate, passengers);
            if (error != "")
            {
                lblSearchError.Text = error;
                lblSearchError.Visible = true;
                return;
            }

            // שמירת פרטי החיפוש ב-Session (התאריכים נשמרים בפורמט ישראלי כמו במסד הנתונים)
            Session["Origin"] = origin;
            Session["Destination"] = destination;
            Session["DepDate"] = Convert.ToDateTime(depDate).ToString("dd/MM/yyyy");
            Session["RetDate"] = Convert.ToDateTime(retDate).ToString("dd/MM/yyyy");
            Session["Passengers"] = Convert.ToInt32(passengers);

            // חיפוש חדש - מוחקים טיסות שנבחרו בחיפוש קודם
            Session["FlightId"] = null;
            Session["FlightNumber"] = null;
            Session["ReturnFlightId"] = null;
            Session["ReturnFlightNumber"] = null;

            Response.Redirect("Flights.aspx");
        }

        // ===== CheckSearch =====
        // מה עושה: בודקת את פרטי החיפוש אחד אחרי השני. מחזירה הודעת שגיאה, או טקסט ריק אם הכול תקין.
        // מאיפה המידע: מקבלת את הערכים מ-BtnSearch_Click (שלקחה אותם מהטופס).
        // מטרה: לא לאפשר חיפוש עם שדות ריקים או לא הגיוניים.
        private string CheckSearch(string origin, string destination, string depDate, string retDate, string passengers)
        {
            if (origin == "0")
            {
                return "אנא בחר מוצא.";
            }
            if (destination == "0")
            {
                return "אנא בחר יעד.";
            }
            if (origin == destination)
            {
                return "המוצא והיעד לא יכולים להיות אותה עיר.";
            }
            if (depDate == "")
            {
                return "אנא בחר תאריך יציאה.";
            }
            if (retDate == "")
            {
                return "אנא בחר תאריך חזרה.";
            }
            if (Convert.ToDateTime(retDate) < Convert.ToDateTime(depDate))
            {
                return "תאריך החזרה חייב להיות אחרי תאריך היציאה.";
            }
            if (!IsNumber(passengers))
            {
                return "אנא הזן מספר נוסעים (מספר בלבד).";
            }
            if (passengers.Length > 3)
            {
                return "מספר הנוסעים גדול מדי.";
            }
            if (Convert.ToInt32(passengers) < 1)
            {
                return "מספר הנוסעים חייב להיות לפחות 1.";
            }

            return "";
        }

        // ===== IsNumber =====
        // מה עושה: עוברת בלולאה על כל תו בטקסט ובודקת שהוא ספרה (0-9). מחזירה true או false.
        // מאיפה המידע: מקבלת את הטקסט מ-CheckSearch (שדה מספר הנוסעים).
        // מטרה: לוודא שהוזן מספר לפני שממירים אותו עם Convert.ToInt32.
        private bool IsNumber(string text)
        {
            if (text == "")
            {
                return false;
            }

            for (int i = 0; i < text.Length; i++)
            {
                if (text[i] < '0' || text[i] > '9')
                {
                    return false;
                }
            }

            return true;
        }

        // ===== כפתורי ניווט =====
        // מה עושים: כל כפתור מעביר לדף אחר באתר.
        // מטרה: ניווט בין הדפים (התחברות, הרשמה, עדכון פרטים, דפי ניהול).
        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }

        protected void BtnRegister_Click(object sender, EventArgs e)
        {
            Response.Redirect("Insert.aspx");
        }

        protected void BtnUpdate_Click(object sender, EventArgs e)
        {
            Response.Redirect("Update.aspx");
        }

        protected void BtnAdminPanel_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddFlight.aspx");
        }

        protected void BtnAdminShowUsers_Click(object sender, EventArgs e)
        {
            Response.Redirect("Users.aspx");
        }

        protected void BtnBookings_Click(object sender, EventArgs e)
        {
            Response.Redirect("Bookings.aspx");
        }

        protected void BtnUpdateTables_Click(object sender, EventArgs e)
        {
            Response.Redirect("UpdateTables.aspx");
        }

        // ===== BtnLogout_Click =====
        // מה עושה: מוחקת את כל ה-Session (המשתמש ופרטי החיפוש) וחוזרת לדף הבית.
        // מטרה: התנתקות מהאתר.
        protected void BtnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("HomePage.aspx");
        }
        protected void BtnMyBookings_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyBookings.aspx");
        }
    }
}
