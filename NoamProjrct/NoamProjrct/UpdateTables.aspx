<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UpdateTables.aspx.cs" Inherits="NoamProjrct.UpdateTables" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Genesis Airways - עדכון טבלאות</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700;900&family=Assistant:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <link href="Styles/UpdateTables.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="admin-container">
            <div class="brand-title">GENESIS AIRWAYS</div>
            <h2 class="admin-title">🗂️ פאנל ניהול - עדכון טבלאות</h2>

            <!-- הודעת הצלחה או שגיאה -->
            <div class="msg-container">
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <!-- ===== הוספת עיר ===== -->
            <div class="table-section">
                <h3 class="section-title">הוספת עיר</h3>
                <div class="form-group">
                    <label>שם העיר (באנגלית):</label>
                    <asp:TextBox ID="txtCity" runat="server" placeholder="Paris" MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="valCity" runat="server" ControlToValidate="txtCity" ValidationGroup="City" ErrorMessage="חובה להזין שם עיר" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="valCityFormat" runat="server" ControlToValidate="txtCity" ValidationGroup="City" ErrorMessage="אותיות באנגלית ורווחים בלבד" ValidationExpression="[A-Za-z ]+" CssClass="validator-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>
                <asp:Button ID="BtnAddCity" runat="server" Text="הוסף עיר" CssClass="btn-submit" ValidationGroup="City" OnClick="BtnAddCity_Click" />
                <asp:GridView ID="GridCities" runat="server" CssClass="grid-view-style" GridLines="None" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="Origin" HeaderText="ערים קיימות" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- ===== הוספת סוג מטוס ===== -->
            <div class="table-section">
                <h3 class="section-title">הוספת סוג מטוס</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label>דגם:</label>
                        <asp:TextBox ID="txtAircraft" runat="server" placeholder="A330-900" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="valAircraft" runat="server" ControlToValidate="txtAircraft" ValidationGroup="Aircraft" ErrorMessage="חובה להזין דגם" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="valAircraftFormat" runat="server" ControlToValidate="txtAircraft" ValidationGroup="Aircraft" ErrorMessage="אותיות באנגלית, מספרים ומקף בלבד" ValidationExpression="[A-Za-z0-9-]+" CssClass="validator-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>
                    <div class="form-group">
                        <label>יצרן:</label>
                        <asp:DropDownList ID="ddlManufacturer" runat="server">
                            <asp:ListItem Text="Airbus" Value="Airbus"></asp:ListItem>
                            <asp:ListItem Text="Boeing" Value="Boeing"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>סוג גוף:</label>
                        <asp:DropDownList ID="ddlBodyType" runat="server">
                            <asp:ListItem Text="גוף צר" Value="גוף צר"></asp:ListItem>
                            <asp:ListItem Text="גוף רחב" Value="גוף רחב"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>מספר מושבים:</label>
                        <asp:TextBox ID="txtSeats" runat="server" placeholder="287" MaxLength="4"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="valSeats" runat="server" ControlToValidate="txtSeats" ValidationGroup="Aircraft" ErrorMessage="חובה להזין מספר מושבים" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="valSeatsNumber" runat="server" ControlToValidate="txtSeats" ValidationGroup="Aircraft" Type="Integer" Operator="GreaterThan" ValueToCompare="0" ErrorMessage="מספר גדול מ-0 בלבד" CssClass="validator-msg" Display="Dynamic"></asp:CompareValidator>
                    </div>
                    <div class="form-group">
                        <label>טווח טיסה (ק"מ):</label>
                        <asp:TextBox ID="txtRange" runat="server" placeholder="13330" MaxLength="5"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="valRange" runat="server" ControlToValidate="txtRange" ValidationGroup="Aircraft" ErrorMessage="חובה להזין טווח" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="valRangeNumber" runat="server" ControlToValidate="txtRange" ValidationGroup="Aircraft" Type="Integer" Operator="GreaterThan" ValueToCompare="0" ErrorMessage="מספר גדול מ-0 בלבד" CssClass="validator-msg" Display="Dynamic"></asp:CompareValidator>
                    </div>
                </div>
                <asp:Button ID="BtnAddAircraft" runat="server" Text="הוסף מטוס" CssClass="btn-submit" ValidationGroup="Aircraft" OnClick="BtnAddAircraft_Click" />
                <asp:GridView ID="GridAircraft" runat="server" CssClass="grid-view-style" GridLines="None" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="Aircraft" HeaderText="דגם" />
                        <asp:BoundField DataField="Manufacturer" HeaderText="יצרן" />
                        <asp:BoundField DataField="BodyType" HeaderText="סוג גוף" />
                        <asp:BoundField DataField="Seats" HeaderText="מושבים" />
                        <asp:BoundField DataField="RangeKm" HeaderText="טווח (ק&quot;מ)" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- ===== הוספת רמת Elite ===== -->
            <div class="table-section">
                <h3 class="section-title">הוספת רמת Elite</h3>
                <div class="form-group">
                    <label>שם הרמה (באנגלית):</label>
                    <asp:TextBox ID="txtTier" runat="server" placeholder="Titanium" MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="valTier" runat="server" ControlToValidate="txtTier" ValidationGroup="Tier" ErrorMessage="חובה להזין שם רמה" CssClass="validator-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="valTierFormat" runat="server" ControlToValidate="txtTier" ValidationGroup="Tier" ErrorMessage="אותיות באנגלית ורווחים בלבד" ValidationExpression="[A-Za-z ]+" CssClass="validator-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>
                <asp:Button ID="BtnAddTier" runat="server" Text="הוסף רמה" CssClass="btn-submit" ValidationGroup="Tier" OnClick="BtnAddTier_Click" />
                <asp:GridView ID="GridTiers" runat="server" CssClass="grid-view-style" GridLines="None" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="MyEliteTier" HeaderText="רמות קיימות" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="back-container">
                <a href="HomePage.aspx" class="btn-top">← חזרה לדף הבית</a>
            </div>
        </div>
    </form>
</body>
</html>
