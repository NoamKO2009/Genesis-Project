<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Insert.aspx.cs" Inherits="NoamProjrct.Insert" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - הרשמת משתמש חדש</title>
    <!-- ייבוא פונטים יוקרתיים ואלגנטיים מ-Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/Insert.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="insert-container">
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="insert-title">📝 טופס הרשמה למערכת</h2>

            <div class="form-row">
                <div class="form-group">
                    <label>שם פרטי:</label>
                    <asp:TextBox ID="txtFirstName" runat="server" placeholder="הכנס שם פרטי"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>שם משפחה:</label>
                    <asp:TextBox ID="txtLastName" runat="server" placeholder="הכנס שם משפחה"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>שם משתמש:</label>
                    <asp:TextBox ID="txtUsername" runat="server" placeholder="בחר שם משתמש"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>אימייל:</label>
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="name@example.com"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>סיסמה:</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="הכנס סיסמה"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>מספר טלפון:</label>
                    <asp:TextBox ID="txtPhone" runat="server" placeholder="050-0000000"></asp:TextBox>
                </div>
            </div>

            <div class="form-group full-width">
                <label>תאריך לידה:</label>
                <asp:TextBox ID="txtBirthDate" runat="server" placeholder="DD/MM/YYYY"></asp:TextBox>
            </div>

            <asp:Button ID="BtnInsertUser" runat="server" Text="הרשמה למערכת" CssClass="btn-submit" OnClick="Insertbutton" />

            <div class="msg-container">
                <asp:Label ID="lblMsg" runat="server" ForeColor="#4ade80"></asp:Label>
            </div>

            <div style="margin-top: 35px; text-align: center;">
                <asp:Button ID="ReturnToHompage" runat="server" Text="← חזרה לדף הבית" CssClass="btn-top" OnClick="ReturnToHompage_Click" />
            </div>
        </div>
    </form>
</body>
</html>