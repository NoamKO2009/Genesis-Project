<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyBookings.aspx.cs" Inherits="NoamProjrct.MyBookings" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="he" dir="rtl">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Genesis Airways - ההזמנות שלי</title>
    <!-- ייבוא פונטים מ-Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/MyBookings.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container">

            <!-- כותרות -->
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="page-title">ההזמנות שלי</h2>
            <p class="page-subtitle">שלום <asp:Literal ID="litUsername" runat="server"></asp:Literal>, כאן מופיעות כל הטיסות שהזמנת.</p>

            <!-- סיכום: כמה הזמנות וכמה נקודות -->
            <asp:Panel ID="pnlStats" runat="server" CssClass="stats-row">
                <div class="stat-box">
                    <span class="stat-value"><asp:Literal ID="litCount" runat="server"></asp:Literal></span>
                    <span class="stat-label">הזמנות</span>
                </div>
                <div class="stat-box">
                    <span class="stat-value"><asp:Literal ID="litPassengers" runat="server"></asp:Literal></span>
                    <span class="stat-label">נוסעים</span>
                </div>
                <div class="stat-box">
                    <span class="stat-value"><asp:Literal ID="litPoints" runat="server"></asp:Literal></span>
                    <span class="stat-label">נקודות שנצברו</span>
                </div>
            </asp:Panel>

            <!-- טבלת ההזמנות של המשתמש -->
            <div class="table-wrapper">
                <asp:GridView ID="GridView1" runat="server" CssClass="grid-view-style" GridLines="None" Width="100%" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="FlightNumber" HeaderText="מספר טיסה" />
                        <asp:BoundField DataField="BookingDate" HeaderText="תאריך הזמנה" />
                        <asp:BoundField DataField="PassengerName" HeaderText="שם הנוסע" />
                        <asp:BoundField DataField="PassengerPhone" HeaderText="טלפון" />
                        <asp:BoundField DataField="FlightClass" HeaderText="מחלקה" />
                        <asp:BoundField DataField="Passengers" HeaderText="נוסעים" />
                        <asp:BoundField DataField="Points" HeaderText="נקודות" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- הודעה כשאין הזמנות -->
            <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty-msg" Visible="false">
                <div class="empty-icon">✈</div>
                <p>עדיין לא הזמנת טיסות.</p>
                <a href="HomePage.aspx" class="btn-gold">לחיפוש טיסות</a>
            </asp:Panel>

            <!-- חזרה לדף הבית -->
            <div class="back-container">
                <a href="HomePage.aspx" class="btn-back">← חזרה לדף הבית</a>
            </div>

        </div>
    </form>
</body>
</html>
