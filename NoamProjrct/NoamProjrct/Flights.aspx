<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Flights.aspx.cs" Inherits="NoamProjrct.Flights" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - תוצאות חיפוש טיסות</title>
    <!-- ייבוא פונטים יוקרתיים ואלגנטיים מ-Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/Flights.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="flights-container">
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="flights-title">תוצאות חיפוש טיסות</h2>

            <div class="controls-row">
                <a href="HomePage.aspx" class="btn-action">← חזור לדף הבית לחיפוש חדש</a>
            </div>

            <!-- חלק 1: טיסות הלוך -->
            <h3 class="flights-title" style="text-align: right; margin-top: 20px; margin-bottom: 10px; font-size: 19px;">טיסות הלוך</h3>
            <asp:Label ID="lblError" runat="server" CssClass="error-msg" Visible="false"></asp:Label>

            <div style="overflow-x: auto; width: 100%;" dir="rtl">
                <asp:GridView ID="GridView1" runat="server" CssClass="grid-view-style" GridLines="None" Width="100%"
                    AutoGenerateColumns="False" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:BoundField DataField="FlightNumber" HeaderText="מספר טיסה" />
                        <asp:BoundField DataField="Origin" HeaderText="מוצא" />
                        <asp:BoundField DataField="Destination" HeaderText="יעד" />
                        <asp:BoundField DataField="FlightDate" HeaderText="תאריך" />
                        <asp:BoundField DataField="FlightTime" HeaderText="שעה" />
                        <asp:BoundField DataField="Price" HeaderText="מחיר ($)" />
                        <asp:BoundField DataField="AvailableSeats" HeaderText="מקומות פנויים" />
                        <asp:ButtonField ButtonType="Button" CommandName="Select" Text="בחר" ControlStyle-CssClass="btn-action" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- חלק 2: טיסות חזור (מוצג רק אם נבחר תאריך חזרה) -->
            <asp:Panel ID="pnlReturnFlights" runat="server" Visible="false" Style="margin-top: 45px; border-top: 1px solid rgba(212, 175, 55, 0.3); padding-top: 30px;">
                <h3 class="flights-title" style="text-align: right; margin-bottom: 10px; font-size: 19px;">טיסות חזור</h3>
                <asp:Label ID="lblReturnError" runat="server" CssClass="error-msg" Visible="false"></asp:Label>

                <div style="overflow-x: auto; width: 100%;" dir="rtl">
                    <asp:GridView ID="GridView2" runat="server" CssClass="grid-view-style" GridLines="None" Width="100%"
                        AutoGenerateColumns="False" OnSelectedIndexChanged="GridView2_SelectedIndexChanged">
                        <Columns>
                            <asp:BoundField DataField="FlightNumber" HeaderText="מספר טיסה" />
                            <asp:BoundField DataField="Origin" HeaderText="מוצא" />
                            <asp:BoundField DataField="Destination" HeaderText="יעד" />
                            <asp:BoundField DataField="FlightDate" HeaderText="תאריך" />
                            <asp:BoundField DataField="FlightTime" HeaderText="שעה" />
                            <asp:BoundField DataField="Price" HeaderText="מחיר ($)" />
                            <asp:BoundField DataField="AvailableSeats" HeaderText="מקומות פנויים" />
                            <asp:ButtonField ButtonType="Button" CommandName="Select" Text="בחר" ControlStyle-CssClass="btn-action" />
                        </Columns>
                    </asp:GridView>
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
