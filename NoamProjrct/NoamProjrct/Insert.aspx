<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Insert.aspx.cs" Inherits="NoamProjrct.Insert" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - הרשמת משתמש חדש</title>
    <!-- ייבוא פונטים יוקרתיים ואלגנטיים מ-Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/Insert.css?v=2" rel="stylesheet" type="text/css" />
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
                    <asp:RequiredFieldValidator ID="valFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="חובה להזין שם פרטי" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label>שם משפחה:</label>
                    <asp:TextBox ID="txtLastName" runat="server" placeholder="הכנס שם משפחה"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="valLastName" runat="server" ControlToValidate="txtLastName" ErrorMessage="חובה להזין שם משפחה" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>שם משתמש:</label>
                    <asp:TextBox ID="txtUsername" runat="server" placeholder="בחר שם משתמש"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="valUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="חובה להזין שם משתמש" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label>אימייל:</label>
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="name@example.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="valEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="חובה להזין אימייל" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="valEmailFormat" runat="server" ControlToValidate="txtEmail" ErrorMessage="אימייל לא תקין (name@example.com)" ValidationExpression="[A-Za-z0-9._-]+@[A-Za-z0-9-]+\.[A-Za-z.]+" CssClass="validator-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>סיסמה:</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="הכנס סיסמה"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="valPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="חובה להזין סיסמה" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="valPasswordLength" runat="server" ControlToValidate="txtPassword" ErrorMessage="הסיסמה חייבת להיות באורך 6 תווים לפחות" ValidationExpression=".{6,}" CssClass="validator-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>
                <div class="form-group">
                    <label>מספר טלפון:</label>
                    <asp:TextBox ID="txtPhone" runat="server" placeholder="050-0000000"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="valPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="חובה להזין טלפון" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="valPhoneFormat" runat="server" ControlToValidate="txtPhone" ErrorMessage="טלפון לא תקין (050-0000000)" ValidationExpression="05[0-9]-[0-9]{7}|05[0-9]{8}" CssClass="validator-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>
            </div>

            <div class="form-group full-width">
                <label>תאריך לידה:</label>
                <asp:TextBox ID="txtBirthDate" runat="server" placeholder="DD/MM/YYYY"></asp:TextBox>
                <asp:RequiredFieldValidator ID="valBirthDate" runat="server" ControlToValidate="txtBirthDate" ErrorMessage="חובה להזין תאריך לידה" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="valBirthDateFormat" runat="server" ControlToValidate="txtBirthDate" ErrorMessage="תאריך לא תקין (DD/MM/YYYY)" ValidationExpression="(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[0-2])/[0-9]{4}" CssClass="validator-msg" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            <asp:Button ID="BtnInsertUser" runat="server" Text="הרשמה למערכת" CssClass="btn-submit" OnClick="Insertbutton" />

            <div class="msg-container">
                <asp:Label ID="lblMsg" runat="server" ForeColor="#4ade80"></asp:Label>
            </div>

            <div style="margin-top: 35px; text-align: center;">
                <asp:Button ID="ReturnToHompage" runat="server" Text="← חזרה לדף הבית" CssClass="btn-top" OnClick="ReturnToHompage_Click" CausesValidation="false" />
            </div>
        </div>
    </form>
</body>
</html>