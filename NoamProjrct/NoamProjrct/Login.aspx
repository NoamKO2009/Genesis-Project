<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="NoamProjrct.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - התחברות</title>
    <!-- ייבוא פונטים יוקרתיים ואלגנטיים מ-Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/Login.css?v=2" rel="stylesheet" type="text/css" />

    <script type="text/javascript">
        function togglePassword() {
            var txt = document.getElementById('<%= txtPassword.ClientID %>');
            var btn = document.getElementById('btnEye');

            if (txt.type === 'password') {
                txt.type = 'text';
                btn.innerHTML = '🙈';
                btn.title = 'הסתר סיסמה';
            } else {
                txt.type = 'password';
                btn.innerHTML = '👁️';
                btn.title = 'הצג סיסמה';
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="login-title">🔐 התחברות למערכת</h2>

            <div class="form-group">
                <label>שם משתמש:</label>
                <asp:TextBox ID="txtUsername" runat="server" placeholder="הכנס שם משתמש"></asp:TextBox>
                <asp:RequiredFieldValidator ID="valUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="חובה להזין שם משתמש" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label>סיסמה:</label>
                <div class="password-wrapper">
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="הכנס סיסמה"></asp:TextBox>
                    <button type="button" id="btnEye" class="btn-eye" onclick="togglePassword()" title="הצג סיסמה">👁️</button>
                </div>
                <asp:RequiredFieldValidator ID="valPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="חובה להזין סיסמה" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="BtnSubmitLogin" runat="server" Text="התחבר" CssClass="btn-submit" OnClick="BtnLogin_Click" />

            <div class="msg-container">
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <div style="margin-top: 40px; text-align: center;">
                <asp:Button ID="ReturnToHompage" runat="server" Text="← חזרה לדף הבית" CssClass="btn-top" OnClick="ReturnToHompage_Click" CausesValidation="false" />
                <br />
                <br />
                <asp:Button ID="ReturnToSignIn" runat="server" Text="אין לך חשבון? הירשם ←" CssClass="btn-top" OnClick="ReturnToSignIn_Click" CausesValidation="false" />
            </div>
        </div>
    </form>
</body>
</html>
