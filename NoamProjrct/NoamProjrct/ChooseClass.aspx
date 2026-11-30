<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChooseClass.aspx.cs" Inherits="NoamProjrct.ChooseClass" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - בחירת מחלקת טיסה</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/ChooseClass.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="page-title">בחירת מחלקת טיסה</h2>
            <div class="flight-info">
                מספר טיסה נבחר: <asp:Label ID="lblFlightNum" runat="server" Font-Bold="true" ForeColor="#d4af37"></asp:Label>
            </div>

            <!-- אזור כרטיסי המחלקות -->
            <div class="classes-grid">
                
                <!-- מחלקה 1: Economy -->
                <div class="class-card">
                    <div>
                        <div class="class-name">Economy</div>
                        <div class="class-subtitle">מחלקת תיירים סטנדרטית</div>
                        <ul class="features-list">
                            <li>תיק אישי קטן</li>
                            <li>כבודה קלה (טרולי) לתא הנוסעים</li>
                            <li>חטיף או ארוחה קלה</li>
                            <li class="disabled">בחירת מושב מראש</li>
                            <li class="disabled">שינוי או ביטול כרטיס</li>
                            <li>צבּיר 2,000 נקודות מועדון</li>
                        </ul>
                    </div>
                    <asp:Button ID="BtnEconomy" runat="server" Text="בחר Economy" CssClass="btn-select-class" OnClick="BtnEconomy_Click" />
                </div>

                <!-- מחלקה 2: Premium Economy (מומלץ) -->
                <div class="class-card featured">
                    <div class="badge-popular">מומלץ</div>
                    <div>
                        <div class="class-name">Premium Economy</div>
                        <div class="class-subtitle">תיירים פרימיום מרווחת</div>
                        <ul class="features-list">
                            <li>תיק אישי קטן</li>
                            <li>2 יחידות כבודה לתא הנוסעים</li>
                            <li>ארוחה חמה עשירה</li>
                            <li>בחירת מושב רגיל לבחירתך</li>
                            <li>שינוי כרטיס תמורת דמי טיפול</li>
                            <li>צבּיר 3,000 נקודות מועדון</li>
                        </ul>
                    </div>
                    <asp:Button ID="BtnPremium" runat="server" Text="בחר Premium Economy" CssClass="btn-select-class" OnClick="BtnPremium_Click" />
                </div>

                <!-- מחלקה 3: Business -->
                <div class="class-card">
                    <div>
                        <div class="class-name">Business</div>
                        <div class="class-subtitle">מחלקת עסקים יוקרתית</div>
                        <ul class="features-list">
                            <li>קדימות בצ'ק-אין ועלייה למטוס</li>
                            <li>2 מזוודות לבטן המטוס + 2 טרולי</li>
                            <li>ארוחות גורמה יוקרתיות ותפריט יינות</li>
                            <li>מושב מיטה נפתח מלא</li>
                            <li>כניסה חופשית לטרקליני החברה</li>
                            <li>צבּיר 5,000 נקודות מועדון</li>
                        </ul>
                    </div>
                    <asp:Button ID="BtnBusiness" runat="server" Text="בחר Business" CssClass="btn-select-class" OnClick="BtnBusiness_Click" />
                </div>

                <!-- מחלקה 4: First Class -->
                <div class="class-card">
                    <div>
                        <div class="class-name">First Class</div>
                        <div class="class-subtitle">מחלקה ראשונה אקסקלוסיבית</div>
                        <ul class="features-list">
                            <li>שירות אישי VIP וקדימות מרבית</li>
                            <li>3 מזוודות לבטן המטוס + כבודה מלאה</li>
                            <li>ארוחות שף אישיות לפי דרישה</li>
                            <li>סוויטה פרטית ופרטיות מוחלטת</li>
                            <li>כניסה לטרקליני VIP והסעות פרטיות</li>
                            <li>צבּיר 8,000 נקודות מועדון</li>
                        </ul>
                    </div>
                    <asp:Button ID="BtnFirst" runat="server" Text="בחר First Class" CssClass="btn-select-class" OnClick="BtnFirst_Click" />
                </div>

            </div>

            <div class="back-link">
                <a href="Flights.aspx">← חזרה לרשימת הטיסות</a>
            </div>
        </div>
    </form>
</body>
</html>