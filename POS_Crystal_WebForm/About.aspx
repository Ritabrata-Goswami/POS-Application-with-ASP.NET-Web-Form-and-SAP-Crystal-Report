<%@ Page Title="About Shop-Keeper" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="POS_Crystal_WebForm.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style type="text/css">
        .main-container{
            padding:7px 5px;
        }
        .about-container{
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
        }
        .info-container{
            margin-top:5vh;
            width:50vw;
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
            gap:10px;
        }
        .info-fld-container{
            width:100%;
            display:flex;
            flex-direction:row;
            align-items:center;
            justify-content:center;
        }
        label{
            font-weight:700;
            font-size:16px;
            width:30%;
        }
        .info-fld{
            width:70%;
            color:#5b5b5b;
            font-size:15px;
        }
    </style>
    <div class="main-container">
        <div class="about-container">
            <h2>John's Retail</h2>
            <div class="info-container">
                <div class="info-fld-container">
                    <label>Shop Name: </label>
                    <asp:Label ID="shopname" runat="server" CssClass="info-fld"></asp:Label>
                </div>
                <div class="info-fld-container">
                    <label>Keeper: </label>
                    <asp:Label ID="keepername" runat="server" CssClass="info-fld"></asp:Label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
