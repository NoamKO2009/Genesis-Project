<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bookings.aspx.cs" Inherits="NoamProjrct.Bookings" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="he" dir="rtl">
<head runat="server">
    <meta charset="utf-8" />
    <title>Genesis Airways - ניהול והצגת הזמנות טיסה</title>
    <!-- ייבוא פונטים יוקרתיים ואלגנטיים מ-Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Playfair+Display:wght@500;700&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/Bookings.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="flights-container">
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="flights-title">ניהול והצגת הזמנות טיסה</h2>

            <div class="controls-row">
                <asp:Button ID="BtnShowAll" runat="server" OnClick="BtnShowAll_Click" Text="הצג את כל ההזמנות" CssClass="btn-action" />
                
                <div class="field-group">
                    <span class="field-label">סינון לפי שם משתמש (Username)</span>
                    <asp:DropDownList ID="ShowUsers" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ShowUsers_OnSelectedIndexChanged" CssClass="search-box-select">
                    </asp:DropDownList>
                </div>
            </div>

            <div style="overflow-x: auto; width: 100%;" dir="rtl">
                <asp:GridView ID="GridView1" runat="server" CssClass="grid-view-style" GridLines="None" Width="100%">
                </asp:GridView>
            </div>

            <div class="back-container">
                <a href="HomePage.aspx" class="btn-top">← חזרה לדף הבית</a>
            </div>
        </div>
    </form>
</body>
</html>