<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OurFleet.aspx.cs" Inherits="NoamProjrct.OurFleet" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - צי החברה</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/OurFleet.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container">

            <!-- כותרות -->
            <div class="header-section">
                <p class="brand-title">GENESIS AIRWAYS</p>
                <h1 class="page-title">צי החברה</h1>
                <p class="page-subtitle">כל סוגי המטוסים שמפעילה Genesis Airways</p>
            </div>

            <!-- סינון לפי יצרן ומספר הדגמים -->
            <div class="controls-row">
                <span class="count-text">מציג <b><asp:Literal ID="litCount" runat="server"></asp:Literal></b> דגמי מטוסים</span>
                <div>
                    <span class="filter-label">יצרן:</span>
                    <asp:DropDownList ID="ddlMaker" runat="server" CssClass="filter-ddl" AutoPostBack="True" OnSelectedIndexChanged="ddlMaker_SelectedIndexChanged">
                        <asp:ListItem Text="כל היצרנים" Value="0"></asp:ListItem>
                        <asp:ListItem Text="Airbus" Value="Airbus"></asp:ListItem>
                        <asp:ListItem Text="Boeing" Value="Boeing"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <!-- כאן הקוד שם את כרטיסי המטוסים מטבלת AircraftType -->
            <div class="fleet-grid">
                <asp:Literal ID="litFleet" runat="server"></asp:Literal>
            </div>

            <!-- ניווט -->
            <div class="footer-nav">
                <a href="Fleet.aspx" class="btn-back">← חזרה ל"מי אנחנו"</a>
                <a href="HomePage.aspx" class="btn-back">← חזרה לדף הבית</a>
            </div>

            <!-- קרדיט לתמונות -->
            <div class="credits">
                התמונות מ-Wikimedia Commons:
                A320, A321, B777-200ER, B777-300ER – Acroterion (CC BY-SA 4.0) ·
                A350-900 – Md Shaifuzzaman Ayon (CC BY-SA 4.0) ·
                A350-1000 – Mitchul Hope (CC BY-SA 4.0) ·
                A380-800 – Konstantin von Wedelstaedt (GFDL 1.2) ·
                B787-8 – Lord of the Wings (CC BY-SA 2.0) ·
                B787-9, B737-800MAX – Sg1959 (CC BY-SA 4.0) ·
                B777X – Dan Nevill (CC BY 2.0) ·
                B737-900ER – 4300streetcar (CC BY 4.0)
            </div>

        </div>
    </form>
</body>
</html>
