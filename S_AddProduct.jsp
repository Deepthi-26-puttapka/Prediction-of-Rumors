<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Server Add Products</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/droid_sans_400-droid_sans_700.font.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<style type="text/css">
<!--
.style1 {font-size: 24px}
-->
</style>

<script language="javascript" type="text/javascript">      <!--Start Reg Validation Jai Siddalinga-->
function valid()
{
var na1=document.s.categorie.value;
if(na1=="--Select--")

{
alert("Please Choose Categorie");
document.s.categorie.focus();
return false;
}
else
{

}

var na2=document.s.subcat.value;
if(na2=="")

{
alert("Please Enter product Sub-Category");
document.s.subcat.focus();
return false;
}

var na3=document.s.name.value;
if(na3=="")

{
alert("Please Enter product name");
document.s.name.focus();
return false;
}

var na4=document.s.price.value;
if(na4=="")

{
alert("Please Enter Price");
document.s.price.focus();
return false;
}

var na5=document.s.desc.value;
if(na5=="")

{
alert("Please Enter Description");
document.s.desc.focus();
return false;
}
var na6=document.s.image.value;
if(na6=="")

{
alert("Please Enter Image");
document.s.image.focus();
return false;
}

var na7=document.s.uses.value;
if(na7=="")

{
alert("Please Enter Product Uses");
document.s.uses.focus();
return false;
}
var na8=document.s.pm.value;
if(na8=="")

{
alert("Please Enter Product Manufactorer");
document.s.pm.focus();
return false;
}

}
</script> 


<style type="text/css">
<!--
.style1 {font-size: 36px}
.style2 {color: #FF00FF}
.style3 {color: #FFFF00}
.style4 {color: #FFFF00; font-weight: bold; }
-->
</style>
</head>
<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
      <div class="logo">
        <h1><a href="index.html" class="style1">PREDICTION OF RUMOR SPREAD IN ONLINE COMMUNITIES USING EQUITABLE ACCOUNTABILITY GAME FRAMEWORK</a></h1>
      </div>
      <div class="clr"></div>
      <div class="menu_nav">
        <ul>
          <li><a href="index.html"><span>Home Page</span></a></li>
          <li class="active"><a href="S_Login.jsp"><span>Server</span></a></li>
          <li><a href="U_Login.jsp"><span>User</span></a></li>
        </ul>
      </div>
      <div class="clr"></div>
      <div class="slider">
        <div id="coin-slider"> <a href="#"><img src="images/slide1.jpg" width="960" height="360" alt="" /><span><big>PREDICTION OF RUMOR SPREAD IN ONLINE COMMUNITIES USING EQUITABLE ACCOUNTABILITY GAME FRAMEWORK</big></span></a> <a href="#"><img src="images/slide2.jpg" width="960" height="360" alt="" /><span><big>PREDICTION OF RUMOR SPREAD IN ONLINE COMMUNITIES USING EQUITABLE ACCOUNTABILITY GAME FRAMEWORK</big></span></a> <a href="#"><img src="images/slide3.jpg" width="960" height="360" alt="" /><span><big>PREDICTION OF RUMOR SPREAD IN ONLINE COMMUNITIES USING EQUITABLE ACCOUNTABILITY GAME FRAMEWORK</big></span></a> </div>
        <div class="clr"></div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="content">
    <div class="content_resize">
      <div class="mainbar">
        <div class="article">
      <h2><span class="style2">Server Add Products...</span></h2>
                        <p>
<%@page import ="java.util.*"%>
<%@ include file="connect.jsp" %>
				<%
	
      	
	

      	try 
	{
      		
      		 ArrayList a1=new ArrayList();
      		
      		 
           
           String query="select categorie FROM categories"; 
           Statement st=connection.createStatement();
           ResultSet rs=st.executeQuery(query);
          
	   while ( rs.next() )
	   {
			a1.add(rs.getString("categorie"));
		
	   }
	   
		
		
%>

<form name="s" method="post" enctype="multipart/form-data" action="S_AddProductConf.jsp" onSubmit="return valid()"  ons target="_top">
 
  <table width="405" border="0" align="center">
    <tr>
      <td width="165" height="33" bgcolor="#FF0000"><div align="center" class="style4"><span class="style8 style3">Select the Categorie </span></div></td>
      <td width="230"><label>
        <select id="s1" name="categorie">
         <option>--Select--</option>
        <% for(int i=0;i<a1.size();i++)
        	  {
        	  %>
           <option><%= a1.get(i)%></option>
           
           <%}%>
        </select>
      </label></td>
    </tr>
	 
	 <tr>
      <td height="36" bgcolor="#FF0000"><div align="center" class="style4"><span class="style8 style3"> Sub-Category </span> </div></td>
      <td><label>
        <input type="text" id="t1" name="subcat">
      </label></td>
    </tr>
	
    <tr>
      <td height="36" bgcolor="#FF0000"><div align="center" class="style4"><span class="style8 style3"> Product Name </span> </div></td>
      <td><label>
        <input type="text" id="t1" name="name">
      </label></td>
    </tr>
	
	 <tr>
      <td height="35" bgcolor="#FF0000"><div align="center" class="style4"><span class="style8 style3">Product Uses </span></div></td>
      <td><label>
        <input type="text" id="t3" name="uses">
      </label></td>
    </tr>
    <tr>
      <td height="51" bgcolor="#FF0000"><div align="center" class="style4"><span class="style8 style3"> Description </span></div></td>
      <td><label>
        <textarea name="desc" id="t2"></textarea>
      </label></td>
    </tr>
   
    <tr>
      <td height="35" bgcolor="#FF0000"><div align="center" class="style4"><span class="style8 style3">Price </span></div></td>
      <td><label>
        <input type="text" id="t3" name="price">
      </label></td>
    </tr>
	
	<tr>
      <td height="35" bgcolor="#FF0000"><div align="center" class="style4"><span class="style8 style3">Product Manufacturer </span></div></td>
      <td><label>
        <input type="text" id="t3" name="pm">
      </label></td>
    </tr>
  
    <tr>
      <td height="38" bgcolor="#FF0000"><div align="center" class="style4"><span class="style8 style3">  Image </span></div></td>
      <td><input type="file" id="userImage" name="image" style="width:100%"  ></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
    </tr>
    <tr>
      <td height="26">
        <div align="right">
          <input type="submit" name="Submit" value="Add Post">
        </div>      </td>
      <td></td>
    </tr>
  </table>
</form>
<%

	   

           connection.close();
          }
         
          catch(Exception e)
          {
            out.println(e.getMessage());
          }
%>
		  </p>
                <p>&nbsp;</p>
                <div align="right" class="style7"><a href="S_Main.jsp">Back</a></div>
                <p></p>
          <div class="clr"></div>
          <div class="img"></div>
          <div class="clr"></div>
        </div>
      </div>
      <div class="sidebar">
        <div class="searchform">
          <form id="formsearch" name="formsearch" method="post" action="#">
            <span>
            <input name="editbox_search" class="editbox_search" id="editbox_search" maxlength="80" value="Search our ste:" type="text" />
            </span>
            <input name="button_search" src="images/search.gif" class="button_search" type="image" />
          </form>
        </div>
        <div class="gadget">
          <h2 class="star"><span>Sidebar</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu">
            <li><a href="S_Main.jsp">Home</a></li>
            <li><a href="S_Login.jsp">LogOut</a></li>
          </ul>
        </div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="fbg"></div>
  <div class="footer">
    <div class="footer_resize">
      <div style="clear:both;"></div>
    </div>
  </div>
</div>
<div align=center></div>
</body>
</html>
