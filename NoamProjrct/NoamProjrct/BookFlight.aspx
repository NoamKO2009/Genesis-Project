<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BookFlight.aspx.cs" Inherits="NoamProjrct.BookFlight" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - טופס הזמנת טיסה</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/BookFlight.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="booking-container">
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="booking-title">טופס אישור הזמנה</h2>

            <!-- הודעות הצלחה / שגיאה -->
            <asp:Label ID="lblSuccess" runat="server" CssClass="success-msg" Visible="false"></asp:Label>
            <asp:Label ID="lblError" runat="server" CssClass="error-msg" Visible="false"></asp:Label>

            <!-- הצגת פרטי הטיסה הנבחרת -->
            <div class="flight-info-box">
                <span style="color: #d4af37; font-weight: bold; font-family: 'Cinzel', serif; display: block; margin-bottom: 5px;">פרטי הטיסה שנבחרה:</span>
                <asp:Label ID="lblFlightDetails" runat="server" Text="טוען פרטי טיסה..."></asp:Label>
            </div>

            <!-- שדות מילוי פרטי הנוסע (תואמים לטבלת Bookings במסד הנתונים) -->
            <div class="form-group">
                <span class="field-label">שם משתמש (Username)</span>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-input" placeholder="הכנס שם משתמש"></asp:TextBox>
            </div>

            <div class="form-group">
                <span class="field-label">שם הנוסע (Passenger Name)</span>
                <asp:TextBox ID="txtPassengerName" runat="server" CssClass="form-input" placeholder="הכנס שם מלא"></asp:TextBox>
            </div>

            <div class="form-group">
                <span class="field-label">מספר טלפון (Phone)</span>
                <asp:TextBox ID="txtPassengerPhone" runat="server" CssClass="form-input" placeholder="050-0000000"></asp:TextBox>
            </div>

            <asp:Button ID="BtnConfirmBooking" runat="server" Text="אישור וביצוע הזמנה" CssClass="btn-submit" OnClick="BtnConfirmBooking_Click" />

            <div class="back-link">
                <a href="Flights.aspx">← חזרה לרשימת הטיסות</a>
            </div>
        </div>
    </form>
</body>
</html>