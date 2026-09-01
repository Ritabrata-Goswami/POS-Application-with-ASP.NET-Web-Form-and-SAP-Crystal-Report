<%@ Page Title="Add Bill" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddBill.aspx.cs" Inherits="POS_Crystal_WebForm.AddBill" %>
<asp:Content ID="AddBillContent" ContentPlaceHolderID="MainContent" runat="server">
    <style type="text/css">
        .main-container{
            padding:7px 5px;
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
        }
        .form-container{
            margin-top:5vh;
            width:60vw;
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
            gap:8px;
        }
        .fld-container{
            width:100%;
            display:flex;
            flex-direction:row;
            align-items:center;
            justify-content:center;
        }
        label{
            width:20%;
            font-size:16px;
            font-weight:700;
        }
        .input-fld{
            width:80%;
            border:1px solid #6f6b6b;
            border-radius:3px;
            padding:6px 5px;
            font-size:15px;
        }
        .item-input-group{
            display:flex; 
            flex-direction:row; 
            gap:3px;
        }
        .submit-btn-container{
            display:flex;
            align-items:center;
            justify-content:center;
            margin-top:3vh;
        }
        .submit-btn{
            border:none;
            border-radius:3px;
            cursor:pointer;
            padding:8px 15px;
            font-size:15px;
            background-color:#5589f4;
            color:#ebebeb;
        }
        .submit-btn:hover{
            transition:0.3s;
            background-color:#1356df;
        }
        .popup-btn{
            border:none;
            border-radius:3px;
            padding:8px 12px;
            cursor:pointer;
            font-size:13px;
            background-color:#159e3b;
            color:aliceblue;
            white-space:nowrap;
        }
        .err-msg{
            font-size:13px;
            font-weight:700;
            color:#ff6a00;
        }
        .sucs-msg{
            font-size:13px;
            font-weight:700;
            color:#10b74e;
        }
    </style>
    <div class="main-container">
        <h3>Create Bill</h3>
        <div style="padding:5px 3px;">
            <span style="color:tomato;font-size:12px;">* field's are mandatory.</span>
        </div>
        <div class="form-container">
            <div class="fld-container">
                <label><span style="color:tomato;">*</span>Customer Name: </label>
                <asp:TextBox ID="custname" runat="server" placeholder="Enter customer name" CssClass="input-fld"></asp:TextBox>
            </div>
            <div class="fld-container">
                <label><span style="color:tomato;">*</span>Customer Phone: </label>
                <asp:TextBox ID="custphone" runat="server" placeholder="Enter customer phone" CssClass="input-fld"></asp:TextBox>
            </div>
            <div class="fld-container">
                <label><span style="color:tomato;">*</span>Buying Date: </label>
                <asp:TextBox ID="buydt" runat="server" TextMode="DateTimeLocal" placeholder="Enter buying date" CssClass="input-fld"></asp:TextBox>
            </div>
            <div class="fld-container">
                <label><span style="color:tomato;">*</span>Item Name: </label>
                <div class="item-input-group">
                    <asp:TextBox ID="itemname" runat="server" placeholder="Enter item name" CssClass="input-fld" style="background-color:#d2cfcf;width:215px;" ReadOnly="true"></asp:TextBox>
                    <button type="button" onclick="OpenPopup()" class="popup-btn">PopUp</button>
                </div>
            </div>
            <div class="fld-container">
                <label><span style="color:tomato;">*</span>Qty: </label>
                <asp:TextBox ID="smplqty" runat="server" TextMode="Number" placeholder="Enter buying qty" CssClass="input-fld" oninput="CalculateTotalPrice()"></asp:TextBox>
            </div>
            <div class="fld-container">
                <label><span style="color:tomato;">*</span>Unit: </label>
                <asp:TextBox ID="smplunit" runat="server" placeholder="Enter unit" CssClass="input-fld" style="background-color:#d2cfcf; " ReadOnly="true"></asp:TextBox>
            </div>
            <div class="fld-container">
                <label><span style="color:tomato;">*</span>Total Price: </label>
                <asp:TextBox ID="smplprice" runat="server" TextMode="Number" placeholder="Enter total price" CssClass="input-fld" style="background-color:#d2cfcf;" ReadOnly="true"></asp:TextBox>
            </div>
            <div class="fld-container">
                <label>Remarks: </label>
                <asp:TextBox ID="remarks" runat="server" TextMode="MultiLine" Rows="3" placeholder="Enter remarks" style="resize:none;" CssClass="input-fld"></asp:TextBox>
            </div>

            <asp:HiddenField ID="hiddenItemCode" runat="server" />
            <asp:HiddenField ID="hiddenItemName" runat="server" />
            <asp:HiddenField ID="hiddenUnit" runat="server"/>
            <asp:HiddenField ID="hiddenTotalPrice" runat="server" />

            <asp:Label ID="errmsg" runat="server" CssClass="err-msg"></asp:Label>
            <asp:Label ID="sucsmsg" runat="server" CssClass="sucs-msg"></asp:Label>
            <div class="submit-btn-container">
                <asp:Button ID="submitbtn" runat="server" CssClass="submit-btn" OnClick="Submit_Bill" Text="Submit"/>
            </div>
        </div>
    </div>
    <script type="text/javascript">
        var ItemCode = "";
        var ItemName = "";
        var UnitPrice = "";
        var TaxPercent = "";
        var ConversionFactor = "";
        var ConversionUnit = "";

        function OpenPopup(){
            const url = "./PopUp.aspx";
            const name = "Item Master";
            const specs = "width=1000,height=500,left=200,top=100,popup=yes";

            const openedWindow = window.open(url, name, specs);
        }
        function RecvItemMasterInfo(arg1, arg2, arg3, arg4, arg5, arg6) {
            $("#<%= itemname.ClientID %>").val(arg2);
            $("#<%= smplunit.ClientID %>").val(arg6);
            $("#<%= hiddenItemCode.ClientID %>").val(arg1);
            $("#<%= hiddenItemName.ClientID %>").val(arg2);
            $("#<%= hiddenUnit.ClientID %>").val(arg6);

            ItemCode = arg1;
            ItemName = arg2;
            UnitPrice = arg3;
            TaxPercent = arg4;
            ConversionFactor = arg5;
            ConversionUnit = arg6;
        }
        function CalculateTotalPrice() {
            let GetQty = $("#<%= smplqty.ClientID%>").val();
            let TotalPrice = (GetQty * UnitPrice * (1 + (TaxPercent/100))).toFixed(2);
            $("#<%= smplprice.ClientID%>").val(TotalPrice);
            $("#<%= hiddenTotalPrice.ClientID %>").val(TotalPrice);
        }
    </script>
</asp:Content>
