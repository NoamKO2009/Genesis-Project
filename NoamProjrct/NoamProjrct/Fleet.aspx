<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Fleet.aspx.cs" Inherits="NoamProjrct.Fleet" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - צי החברה</title>
    <!-- ייבוא פונטים יוקרתיים ואלגנטיים מ-Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/Fleet.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <!-- תמונת הרקע של הצי -->
    <img src="images/Fleet.jpg" alt="Genesis Fleet" class="bg-img" />

    <form id="form1" runat="server">
        <div class="page-container">

            <!-- כותרות -->
            <div class="header-section">
                <h1 class="page-subtitle">מי אנחנו?</h1>
            </div>

            <!-- אזור ההסברים המשתלב ישירות על התמונה -->
            <div class="fleet-description-area">
                <p><strong>חברת Genesis Airways</strong> מפעילה את צי המטוסים המתקדם, היוקרתי והבטחוני ביותר בעולם התעופה המסחרית.</p>
                <p>כל מטוסינו עוצבו בקפידה רבה כדי להעניק לנוסעי היוקרה וה-Elite חוויית טיסה חסרת פשרות, עם מערכות בידור מתקדמות, מחלקות עסקים פרטיות לחלוטין ושקט אבסולוטי בתא הנוסעים.</p>
            </div>

            <!-- קישור לדף צי החברה וכפתור חזרה לדף הבית -->
            <div class="footer-nav">
                <a href="OurFleet.aspx" class="btn-fleet">✈ צי החברה</a>
                <a href="HomePage.aspx" class="btn-back">← חזרה לדף הבית</a>
            </div>

        </div>
    </form>
</body>
</html>
