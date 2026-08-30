<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PopUp.aspx.cs" Inherits="POS_Crystal_WebForm.PopUp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Select Item - POS</title>
    <style type="text/css">
        body{
            font-family:Arial, Helvetica, sans-serif;
        }
        .main-container{
            padding:7px 5px;
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
        }
        .err-msg{
            font-size:13px;
            font-weight:700;
            color:#ff6a00;
        }
        .gridviewhdr th{
            padding:7px 15px;
        }
        .gridviewrow td{
            padding:7px 15px;
            cursor:pointer;
        }
        .gridviewrow:hover{
            transition:0.3s;
            background-color:#0c9fa9;
        }
    </style>
</head>
<body>
    <div class="main-container">
        <h2>Select Item</h2>
        <form style="margin-top:2vh" runat="server">
            <asp:Label ID="errmsg" runat="server" CssClass="err-msg"></asp:Label>
            <asp:GridView ID="displayitem" 
                            runat="server" 
                            AutoGenerateColumns="false" 
                            EmptyDataText="No Data Found!" 
                            DataKeyNames="Id" 
                            OnSelectedIndexChanged="Displayitem_SelectedIndexChanged" 
                            AutoGenerateSelectButton="false">
                <HeaderStyle backcolor="#1d6ff6" 
                            forecolor="#d9d9db" 
                            CssClass="gridviewhdr" 
                            VerticalAlign="Middle" 
                            Font-Bold="true" 
                            Font-Size="15px" 
                            HorizontalAlign="Center" BorderColor="Yellow"/>
                <rowstyle backcolor="LightCyan" forecolor="DarkBlue" Font-Italic="false" Font-Size="14px" CssClass="gridviewrow" />   
                <alternatingrowstyle backcolor="PaleTurquoise" forecolor="DarkBlue" Font-Italic="false" Font-Size="14px" CssClass="gridviewrow"/>
                <Columns>
                    <asp:TemplateField HeaderText="Select Row">
                        <ItemTemplate>
                            <button type="button" onclick="SelectRow('<%#Eval("ItemCode") %>','<%# Eval("ItemName").ToString().Replace("'", "\\'") %>','<%# Eval("UnitPrice") %>','<%# Eval("TaxPercent") %>','<%# Eval("ConversionFactor") %>','<%# Eval("ConversionUnit") %>')">Select</button>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Id" HeaderText="Id" />
                    <asp:BoundField DataField="ItemCode" HeaderText="Item Code" />
                    <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                    <asp:BoundField DataField="UnitPrice" HeaderText="Unit Price" />
                    <asp:BoundField DataField="TaxPercent" HeaderText="Tax %" />
                    <asp:BoundField DataField="ConversionFactor" HeaderText="Conversion Factor" />
                    <asp:BoundField DataField="ConversionUnit" HeaderText="Unit" />
                </Columns>
            </asp:GridView>
        </form>
    </div>
    <script type="text/javascript">
        function SelectRow(arg1, arg2, arg3, arg4, arg5, arg6) {
            if (window.opener && !window.opener.closed) {
                window.opener.RecvItemMasterInfo(arg1, arg2, arg3, arg4, arg5, arg6);
                window.close();
            } else {
                alert("Parent window was closed! Process tenminated.");
            }
        }
    </script>
</body>
</html>
