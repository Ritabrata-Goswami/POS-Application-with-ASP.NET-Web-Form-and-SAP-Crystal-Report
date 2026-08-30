<%@ Page Title="Display Bill" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DisplayBill.aspx.cs" Inherits="POS_Crystal_WebForm.DisplayBill" %>
<asp:Content ID="DisplayBillContent" ContentPlaceHolderID="MainContent" runat="server">
    <style type="text/css">
        .main-container{
            padding:7px 5px;
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
            color:#5ec58f
        }
        .gridviewhdr th{
            border: 1px solid #726a6a;
            padding:7px 15px;
        }
        .gridviewrow td{
            border: 1px solid #726a6a;
            padding:7px 15px;
            cursor:pointer;
        }
        .gridviewrow:hover{
            transition:0.3s;
            background-color:#0c9fa9;
        }
    </style>
    <div class="main-container">
        <h2>Display All Bill</h2>
        <asp:Label ID="errmsg" runat="server" CssClass="err-msg"></asp:Label>
        <asp:GridView ID="displaybill" 
                        runat="server" 
                        AutoGenerateColumns="false" 
                        EmptyDataText="No Data Found!" 
                        DataKeyNames="Id">
            <EmptyDataRowStyle ForeColor="Red" Font-Bold="true" BackColor="LightGray" />
            <HeaderStyle backcolor="#1d6ff6" 
                        forecolor="#d9d9db" 
                        CssClass="gridviewhdr" 
                        VerticalAlign="Middle" 
                        Font-Bold="true" 
                        Font-Size="15px" 
                        HorizontalAlign="Center" BorderColor="#000000"/>
            <rowstyle backcolor="#86cba7" forecolor="DarkBlue" Font-Italic="false" Font-Size="14px" CssClass="gridviewrow" />   
            <alternatingrowstyle backcolor="#5ec58f" forecolor="DarkBlue" Font-Italic="false" Font-Size="14px" CssClass="gridviewrow"/>
            <Columns>
                <asp:TemplateField HeaderText="S.No.">
                    <ItemTemplate>
                        <%# Container.DataItemIndex + 1 %>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Select Row">
                    <ItemTemplate>
                        <asp:HyperLink ID="displayrpt" runat="server" NavigateUrl='<%# "http://localhost:57035/?BillNo=" + Eval("BillNo") %>' Target="_blank">Print Invoice</asp:HyperLink>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="BillNo" HeaderText="Bill No" />
                <asp:BoundField DataField="ItemCode" HeaderText="Item Code" />
                <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                <asp:BoundField DataField="CustName" HeaderText="Customer Name" />
                <asp:BoundField DataField="CustPh" HeaderText="Customer Phone"/>
                <asp:BoundField DataField="BillDate" HeaderText="Bill Date"/>
                <asp:BoundField DataField="Qty" HeaderText="Quantity" />
                <asp:BoundField DataField="Unit" HeaderText="Unit" />
                <asp:BoundField DataField="TotPrice" HeaderText="Total Price"/>
                <asp:BoundField DataField="ShopName" HeaderText="Shop Name" />
                <asp:BoundField DataField="Remarks" HeaderText="Bill Remarks" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
