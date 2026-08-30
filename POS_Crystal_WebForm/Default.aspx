<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="POS_Crystal_WebForm.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <script src="https://ajax.aspnetcdn.com/ajax/jQuery/jquery-3.7.1.min.js"></script>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <meta name="keywords" content="POS, POS Systems, John retail POS" />
    <title>Login - POS System</title>
    <style type="text/css">
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }
        body{
            font-family:Arial;
        }
        .main-container{
            padding:5px 5px;
        }
        .sub-container1{
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
        }
        .header-container{
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
            padding:3px 2px;
            gap:10px;
        }
        h4{
            color:#515151;
        }
        .logo-img{
            width:100px;
            height:100px;
            border-radius:50%;
        }
        .login-form-container{
            border:none;
            background-color:#e3e3e3;
            border-radius:5px;
            padding:10px 15px;
            width:55vw;
            margin-top:5vh;
        }
        .input-fld-main-container{
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
            gap:5px;
        }
        .fld-container{
            display:flex;
            flex-direction:row;
            gap:10px;
            width:50%;
        }
        label{
            font-size:15px;
            font-weight:700;
            width:30%;
        }
        .input-fld{
            width:70%;
            padding:5px 5px;
            border:1px solid #b8b8b8;
            border-radius:3px;
        }
        .err-msg-container{
            margin-top:1vh;
            padding:3px 2px;
            text-align:center;
        }
        .err-msg{
            font-size:11px;
            font-weight:700;
            color:#ff3131;
        }
        .login-btn-container{
            margin-top:3vh;
            display:flex;
            align-items:center;
            justify-content:center;
        }
        .login-btn{
            border:none;
            border-radius:3px;
            background-color:#0d9c4f;
            color:#dfdddd;
            cursor:pointer;
            font-size:15px;
            padding:8px 15px;
        }
        .login-btn:hover{
            transition:0.3s;
            background-color:#097d4f;
        }
    </style>

</head>
<body>
    <div class="main-container">
        <div class="sub-container1">
            <div class="header-container">
                <img src="./img/retail-icon.jpg" title="john's retail logo" class="logo-img"/>
                <h1>John's Retail</h1>
                <h4>Welcome to POS application</h4>
            </div>
            <form class="login-form-container" runat="server" method="post">
                <div class="input-fld-main-container">
                    <div class="fld-container">
                        <label>User Id: </label>
                        <asp:TextBox runat="server" ID="userid" CssClass="input-fld" placeholder="Enter user id..."></asp:TextBox>
                    </div>
                    <div class="fld-container">
                        <label>Password: </label>
                        <asp:TextBox TextMode="Password" runat="server" ID="userpass" CssClass="input-fld" placeholder="Enter password..."></asp:TextBox>
                    </div>
                    <div class="fld-container">
                        <label>Select Shop: </label>
                        <asp:DropDownList ID="shoplist" runat="server" CssClass="input-fld"></asp:DropDownList>
                    </div>
                </div>
                <div class="err-msg-container">
                    <asp:Label runat="server" ID="errmsg" CssClass="err-msg"></asp:Label>
                </div>
                <div class="login-btn-container">
                    <asp:Button ID="loginbtn" OnClick="SubmitLogin" OnClientClick="return ValidateLogin()" runat="server" Text="Login" CssClass="login-btn"/>
                </div>
            </form>
        </div>
    </div>

    <script type="text/javascript">
        function ValidateLogin() {
            var userId = $("#<%=userid.ClientID%>").val();
            var userPass = $("#<%=userpass.ClientID%>").val();
            if (userId === "" || userPass === "") {
                if (userId === "") {
                    alert("Please enter the user id!");
                } if (userPass === "") {
                    alert("Please enter the user password!");
                }

                return;
            }
        }
    </script>
</body>
</html>
