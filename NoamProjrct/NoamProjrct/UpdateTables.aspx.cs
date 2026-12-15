using System;
using System.Data.OleDb;
using System.Web.UI.WebControls;

namespace NoamProjrct
{
    // דף ניהול (למנהל): הוספת ערים, סוגי מטוסים ורמות Elite לטבלאות במסד
    public partial class UpdateTables : System.Web.UI.Page
    {
        // ===== Page_Load =====
        // מה עושה: מוודאת שהמשתמש הוא מנהל, ובכניסה הראשונה מציגה את שלוש הטבלאות.
        // מאיפה המידע: הפונקציות IsUserAdmin ו-LoadTables.
        // מטרה: שרק מנהל יוכל להיכנס לדף ולשנות את הטבלאות.
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsUserAdmin())
            {
                Response.Redirect("HomePage.aspx");
            }

            if (!IsPostBack)
            {
                LoadTables();
            }
        }

        // ===== IsUserAdmin =====
        // מה עושה: בודקת האם המשתמש המחובר הוא מנהל. מחזירה true או false.
        // מאיפה המידע: Session["LoggedUser"] והעמודה MyIsAdmin בטבלת Users.
        // מטרה: לחסום את הדף למי שאינו מנהל.
        private bool IsUserAdmin()
        {
            if (Session["LoggedUser"] == null)
            {
                return false;
            }

            string username = Session["LoggedUser"].ToString();
            return IsExists("SELECT COUNT(*) FROM Users WHERE Username = '" + username + "' AND MyIsAdmin = 'True'");
        }

        // ===== LoadTables =====
        // מה עושה: ממלאת את שלושת ה-GridView: ערים, מטוסים ורמות Elite.
        // מאיפה המידע: הטבלאות OriginDestination, AircraftType ו-MyEliteTier.
        // מטרה: שהמנהל יראה מה כבר קיים, ויראה מיד את מה שהוסיף.
        private void LoadTables()
        {
            FillGrid(GridCities, "SELECT DISTINCT Origin FROM OriginDestination");
            FillGrid(GridAircraft, "SELECT Aircraft, Manufacturer, BodyType, Seats, RangeKm FROM AircraftType ORDER BY Aircraft");
            FillGrid(GridTiers, "SELECT MyEliteTier FROM MyEliteTier");
        }

        // ===== FillGrid =====
        // מה עושה: מריצה שאילתת SELECT ומציגה את התוצאה בטבלה (GridView) שקיבלה.
        // מאיפה המידע: השאילתה שהתקבלה מ-LoadTables.
        // מטרה: לא לכתוב את אותו קוד שלוש פעמים.
        private void FillGrid(GridView grid, string sql)
        {
            OleDbConnection Con1 = new OleDbConnection();
            Con1.ConnectionString = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + Server.MapPath("") + "\\usersdb.accdb";
            Con1.Open();

            OleDbCommand cmd = new OleDbCommand(sql, Con1);
            OleDbDataReader Dr = cmd.ExecuteReader();

            grid.DataSource = Dr;
            grid.DataBind();

            Dr.Close();
            Con1.Close();
        }

        // ===== IsExists =====
        // מה עושה: מריצה SELECT COUNT(*) ומחזירה true אם נמצאה לפחות שורה אחת.
        // מאיפה המידע: השאילתה שהתקבלה מהפונקציה שקראה לה.
        // מטרה: לבדוק אם ערך כבר קיים בטבלה, כדי שלא יהיו כפילויות.
        private bool IsExists(string sql)
        {
            OleDbConnection Con1 = new OleDbConnection();
            Con1.ConnectionString = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + Server.MapPath("") + "\\usersdb.accdb";
            Con1.Open();

            OleDbCommand cmd = new OleDbCommand(sql, Con1);
            int count = Convert.ToInt32(cmd.ExecuteScalar());

            Con1.Close();

            return count > 0;
        }

        // ===== InsertRow =====
        // מה עושה: מריצה פקודת INSERT במסד.
        // מאיפה המידע: הפקודה שהתקבלה מאחת מפונקציות ההוספה.
        // מטרה: הוספת שורה לטבלה.
        private void InsertRow(string sql)
        {
            OleDbConnection Con1 = new OleDbConnection();
            Con1.ConnectionString = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + Server.MapPath("") + "\\usersdb.accdb";
            Con1.Open();

            OleDbCommand cmd = new OleDbCommand(sql, Con1);
            cmd.ExecuteNonQuery();

            Con1.Close();
        }

        // ===== ShowError / ShowSuccess =====
        // מה עושות: מציגות הודעה למנהל - אדומה לשגיאה, ירוקה להצלחה.
        private void ShowError(string text)
        {
            lblMsg.ForeColor = System.Drawing.Color.Red;
            lblMsg.Text = text;
        }

        private void ShowSuccess(string text)
        {
            lblMsg.ForeColor = System.Drawing.Color.FromArgb(74, 222, 128);
            lblMsg.Text = text;
        }

        // ===== BtnAddCity_Click =====
        // מה עושה: מוסיפה עיר חדשה לטבלת OriginDestination, גם כמוצא וגם כיעד.
        // מאיפה המידע: התיבה txtCity.
        // מטרה: שהעיר תופיע ברשימות המוצא והיעד בחיפוש ובהוספת טיסה.
        protected void BtnAddCity_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string city = txtCity.Text.Trim();

            if (IsExists("SELECT COUNT(*) FROM OriginDestination WHERE Origin = '" + city + "'"))
            {
                ShowError("העיר " + city + " כבר קיימת.");
                return;
            }

            InsertRow("INSERT INTO OriginDestination (Origin, Destination) VALUES ('" + city + "', '" + city + "')");

            txtCity.Text = "";
            ShowSuccess("העיר " + city + " נוספה בהצלחה!");
            LoadTables();
        }

        // ===== BtnAddAircraft_Click =====
        // מה עושה: מוסיפה סוג מטוס חדש לטבלת AircraftType.
        // מאיפה המידע: שדות הטופס (דגם, יצרן, סוג גוף, מושבים, טווח).
        // מטרה: שהמטוס יופיע בהוספת טיסה ובדף צי החברה.
        protected void BtnAddAircraft_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string aircraft = txtAircraft.Text.Trim();

            if (IsExists("SELECT COUNT(*) FROM AircraftType WHERE Aircraft = '" + aircraft + "'"))
            {
                ShowError("המטוס " + aircraft + " כבר קיים.");
                return;
            }

            InsertRow("INSERT INTO AircraftType (Aircraft, Manufacturer, BodyType, Seats, RangeKm) VALUES ('" +
                aircraft + "', '" +
                ddlManufacturer.SelectedValue + "', '" +
                ddlBodyType.SelectedValue + "', " +
                txtSeats.Text + ", " +
                txtRange.Text + ")");

            txtAircraft.Text = "";
            txtSeats.Text = "";
            txtRange.Text = "";
            ShowSuccess("המטוס " + aircraft + " נוסף בהצלחה!");
            LoadTables();
        }

        // ===== BtnAddTier_Click =====
        // מה עושה: מוסיפה רמת Elite חדשה לטבלת MyEliteTier.
        // מאיפה המידע: התיבה txtTier.
        // מטרה: שהרמה תופיע בסינון בדף ניהול המשתמשים.
        protected void BtnAddTier_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string tier = txtTier.Text.Trim();

            if (IsExists("SELECT COUNT(*) FROM MyEliteTier WHERE MyEliteTier = '" + tier + "'"))
            {
                ShowError("הרמה " + tier + " כבר קיימת.");
                return;
            }

            InsertRow("INSERT INTO MyEliteTier (MyEliteTier) VALUES ('" + tier + "')");

            txtTier.Text = "";
            ShowSuccess("הרמה " + tier + " נוספה בהצלחה!");
            LoadTables();
        }
    }
}
