<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Update.aspx.cs" Inherits="NoamProjrct.Update" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - עדכון פרטי משתמש</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/Update.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="update-container">
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="update-title">✏️ עדכון פרטי משתמש</h2>

            <!-- פרטים נוכחיים לצורך אימות -->
            <div class="form-group">
                <label>שם משתמש קיים:</label>
                <asp:TextBox ID="up4" runat="server" placeholder="הכנס שם משתמש נוכחי"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>סיסמה קיימת:</label>
                <asp:TextBox ID="up5" runat="server" TextMode="Password" placeholder="הכנס סיסמה נוכחית"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>אימייל קיים:</label>
                <asp:TextBox ID="upOldEmail" runat="server" ReadOnly="true"></asp:TextBox>
            </div>

            <hr style="border: 0; border-top: 1px solid #334155; margin: 25px 0;" />

            <!-- פרטים חדשים לעדכון -->
            <div class="form-group">
                <label>שם משתמש חדש:</label>
                <asp:TextBox ID="up1" runat="server" placeholder="הכנס שם משתמש חדש"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>סיסמה חדשה:</label>
                <asp:TextBox ID="up2" runat="server" TextMode="Password" placeholder="הכנס סיסמה חדשה"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>אימייל חדש:</label>
                <asp:TextBox ID="upEmail" runat="server" TextMode="Email" placeholder="הכנס אימייל חדש"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server" Text="עדכן פרטים" CssClass="btn-submit" OnClick="Updatebutton" />

            <div class="msg-container">
                <asp:Label ID="lblMsg" runat="server" ForeColor="#4ade80"></asp:Label>
            </div>

            <div class="back-container">
                <a href="HomePage.aspx" class="btn-top">← חזרה לדף הבית</a>
            </div>
        </div>
    </form>
</body>
</html>