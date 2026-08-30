## POS Application By ASP.NET Web Form (v4.7.2) and Crystal Report.

#### How the project was created:
1. First created Web Form project named ```POS_Crystal_WebForm```. Then right clicked the solution and add a new project by selecting Crystal Report Web Application and named it ```Crystal_POS```.
2. In ```Crystal_POS``` project, copy the folder named ```crystalreportviewers13``` from ```C:\inetpub\wwwroot\aspnet_client\system_web\4_0_30319\``` and directly paste it in the root dir where Web.config is present.
3. Add ```<script type="text/javascript" src="/crystalreportviewers13/js/crviewer/crv.js"></script>``` this tag in ```Default.aspx``` page in order to display the SAP Crystal Report in browser.
4. Build the solution and run. The project structure is now ready to work with.

Knowledge of crystal report development will help you to design the invoice.

  ![POS Crystal Report](./Files/Crystal_Report.png)