<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import ="java.sql.Connection" %>
<%@ page import ="java.sql.DriverManager"%>
<%@ page import ="java.sql.ResultSet"%>
<%@ page import ="java.sql.SQLException"%>
<%@ page import ="java.sql.Statement"%>
<%@ page import = "java.io.*" %>
<%@ page import = "java.sql.Date" %>

<%!
  // Page-level declarations so that u and p are visible universally in this JSP
  String u = "425244";
  String p = "Farhan@12345";
  String url = "jdbc:mysql://mysql-invoicemanager.alwaysdata.net:3306/invoicemanager_invoice?useSSL=false&serverTimezone=UTC";
%>

<!DOCTYPE html>
<html>
<head>
<title>Invoice Manager</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<script src="https://kit.fontawesome.com/a8e1a660e9.js" crossorigin="anonymous"></script>
<link href="https://blogfonts.com/css/aWQ9MTUzMjQ5JnN1Yj0yNDkmYz1mJnR0Zj1GdXR1cmFQVEJvb2sub3RmJm49ZnV0dXJhLXB0LTM/Futura PT.otf" rel="stylesheet" type="text/css"/>
<link rel="stylesheet" href="style/style.css">
<script src="javascript/javascript.js"></script>
<script type="text/javascript" charset="utf8" src="http://ajax.aspnetcdn.com/ajax/jQuery/jquery-1.8.2.min.js"></script>
<script type="text/javascript" charset="utf8" src="http://ajax.aspnetcdn.com/ajax/jquery.dataTables/1.9.4/jquery.dataTables.min.js"></script>
<script>
    var CONTEXT_PATH = '<%= request.getContextPath() %>';
</script>

</head>
<body>

  <!-- Header part-->
   <div class="header">
       <div class="whitewolf">
            <img src="images/Group.svg" id="logo_left" onclick="home()">
       </div>
      
       <div class="logo">
        <img src="images/logo.svg" id="logo_right" onclick="home()">
       </div>
   </div>
   <!-- Invoice List Title-->
   <div class="invoice_list">
       <p>Invoice List</p>
     </div>

   <!-- Invoice Table-->
    <div class="invoice_table">
    
        <div class="menu_bar">
            <!-- Add button-->
          <div>
           <button type="button" id="add_btn" onclick="addmyFunction()"><img src="images/plus.png"><p id="addtext">Add</p></button>
          </div>
           <!-- Edit button-->
          <div>
           <button type="button" id="edit_btn" onclick="editmyFunction()"><img src="images/pencil.png"><p id="edittext">Edit</p></button>
         </div>
         <!-- Delete button-->
         <div>
           <button type="button" id="delete_btn" onclick="deletemyFunction()"><img src="images/minus.png"><p id="deletetext">Delete</p></button>
         </div>
         <!-- Search Bar portion-->
         <div class="search_bar">
         <form method="GET" name="searchresult" id="searchresult">
           <!-- Search input -->
           <input type="text" id="inputtext" placeholder="   Search by Invoice Number" name="searchtxt" onclick="searchboxcolormyFunction()">
           <!-- Search Button -->
           <button type="submit" id="search_btn" onclick="searchmyFunction()"><img src="images/search.svg"></button>
         </form>
          </div>   
       </div>

      <form method="get" name="formvalidation" id="formvalidation">

        <div class="table" style="height: 620px;overflow-y: scroll;" id="tablepopup">
           <table id="tab" style="text-align:left;">

              <%
                  String searchtext = request.getParameter("searchtxt");

                  boolean isEmptySearch = (searchtext == null || searchtext.trim().isEmpty());

                  if (isEmptySearch) {
              %>
                  <!-- Table Head -->
                  <tr>
                      <th><input type="checkbox" id="vehicle3" name="vehicle3" value="Boat"></th>
                      <th>Customer Name</th>
                      <th>Customer No</th> 
                      <th>Invoice Id</th>
                      <th>Invoice Amount</th>
                      <th>Due Date</th>
                      <th>Predicted Payment Date</th>
                      <th>Notes</th>
                  </tr>

              <%
                      String query = "SELECT * FROM invoice_data";
                      try {
                          Class.forName("com.mysql.cj.jdbc.Driver");
                          Connection con = DriverManager.getConnection(url, u, p);
                          Statement stmt = con.createStatement();
                          ResultSet rs = stmt.executeQuery(query);

                          while (rs.next()) {
                              long invoiceId = rs.getLong("invoice_id");
                              String id = "idno" + invoiceId;
              %>
                              <tr id="<%=id%>">
                              <td><input type="checkbox" name="id" value="<%=invoiceId%>" onChange="myFunction('<%=id%>', this)" class="messageCheckbox"></td>
                              <td><%= rs.getString("name_customer") %></td>
                              <td><%= rs.getString("cust_number") %></td>
                              <td><%= invoiceId %></td>
                              <td><%= rs.getFloat("total_open_amount") %></td>
                              <td><%= rs.getDate("due_in_date") %></td>
                              <td><!-- Predicted payment date if your DB has it --></td>
                              <td><%= rs.getString("Notes") != null ? rs.getString("Notes") : "" %></td>
                              </tr>
              <%
                          }
                          con.close();
                      } catch (Exception e) {
                          out.println("Database error: " + e.getMessage());
                      }
                  } else {
                      String queryy = "SELECT * FROM invoice_data WHERE invoice_id = " + searchtext.trim();
                      try {
                          Class.forName("com.mysql.cj.jdbc.Driver");
                          Connection connect = DriverManager.getConnection(url, u, p);
                          Statement st = connect.createStatement();
                          ResultSet res = st.executeQuery(queryy);

                          if (!res.next()) {
              %>
                              <tr><td colspan="8" style="text-align:center; padding: 20px;">
                                  <div class="norecord" style="width:100%; height:100%; position:relative;">
                                      <div class="items" style="text-align:center;">
                                          <div><img src="images/error.svg" id="error" alt="No Records Found"></div>
                                          <div><h1 id="norecords">No records found</h1></div>
                                          <div><h3>Try adjusting your search to find what you are looking for.</h3></div>
                                          <div><h4 onclick="home()" style="cursor:pointer; color:#2980b9;">Clear Search</h4></div>
                                      </div>
                                  </div>
                              </td></tr>
              <%
                          } else {
              %>
                              <tr>
                                  <th><input type="checkbox" id="vehicle3" name="vehicle3" value="Boat"></th>
                                  <th>Customer Name</th>
                                  <th>Customer No</th>
                                  <th>Invoice Id</th>
                                  <th>Invoice Amount</th>
                                  <th>Due Date</th>
                                  <th>Predicted Payment Date</th>
                                  <th>Notes</th>
                              </tr>
              <%
                              do {
                                  long invoiceId = res.getLong("invoice_id");
                                  String id = "idno" + invoiceId;
              %>
                              <tr id="<%=id%>">
                              <td><input type="checkbox" name="id" value="<%=invoiceId%>" onChange="myFunction('<%=id%>', this)" class="messageCheckbox"></td>
                              <td><%= res.getString("name_customer") %></td>
                              <td><%= res.getString("cust_number") %></td>
                              <td><%= invoiceId %></td>
                              <td><%= res.getFloat("total_open_amount") %></td>
                              <td><%= res.getDate("due_in_date") %></td>
                              <td><!-- Predicted payment date if your DB has it --></td>
                              <td><%= res.getString("Notes") != null ? res.getString("Notes") : "" %></td>
                              </tr>
              <%
                              } while (res.next());
                              connect.close();
                          }
                      } catch (Exception e) {
                          out.println("Database error: " + e.getMessage());
                      }
                  }
              %>

            </table>
        </div>

      </div>
<!-- Edit Invoice POP UP Box -->
      <div class="edit_invoice" id="edit_popup" style="display:none;">
        <form action="update" method="get" id="editedinvoicedetail" name="editedinvoicedetail">
          <div class="title">
            <div>
              <h2>Edit Invoice</h2>
            </div>
            <div>
              <img src="images/close.svg" alt="close" id="close_btn" onclick="closebox()" style="cursor:pointer;">
            </div>
          </div>
          <div class="invoice_amount">
            <div>
              <h2>Invoice Amount</h2>
            </div>
            <div>
              <input type="hidden" name="invoice_id" value="<%=request.getAttribute("idd")%>">
              <input type="text" id="inputamt" placeholder="$56354.52" name="invoice_amt" value="<%=request.getAttribute("invoiceamt")%>">
            </div>
          </div>
          <div class="Notes">
            <div>
              <h2>Notes</h2>
            </div>
            <div>
              <input type="text" id="inputnotes" placeholder="Enter Your Notes...." name="note" value="<%=request.getAttribute("notes")%>">
            </div>
          </div>
          <div class="footer_part">
            <div>
              <h2 onclick="closebox()" style="cursor:pointer;">Cancel</h2>
            </div>
            <div>
              <button type="submit" id="save_btn">Save</button>
            </div>
            <div>
              <button type="button" id="reset_btn" onclick="resetvalue()">Reset</button>
            </div>
          </div>
        </form>
        <script>
          function resetvalue() {
            var amt = '<%=request.getAttribute("invoiceamt") != null ? request.getAttribute("invoiceamt") : "" %>';
            var notes = '<%=request.getAttribute("notes") != null ? request.getAttribute("notes") : "" %>';
            document.getElementById("inputamt").value = amt;
            document.getElementById("inputnotes").value = notes;
          }
        </script>
      </div>
<!-- Delete Invoice POP UP -->
      <div class="delete_box" id="delete_popup">
        <div class="headerpart">
          <div>
            <h2>Delete Invoice</h2>
          </div>
          <div>
            <img src="images/close.svg" alt="close" id="close_btn" onclick="closedelete()">
          </div>
        </div>
      <div>
        <p>You'll lose your record(s) after this action. We can't recover them once you delete.<br><br>Are you sure you want to <span style="color: #FF5E5E;">permanently delete</span> them?</p>
      </div>
    <div class="footerpart">
      <div>
        <button type="button" id="deletebtn" onclick="deleteform()">Delete</button>
      </div>
      <div>
        <button type="button" id="cancelbtn" onclick="closedelete()">Cancel</button>
      </div>
    </div>
    </div>
<!-- Add Invoice POP UP -->
    <div class="add_invoice" id="add_popup">
      <div class="addheader">
        <div>
          <h2>Add Invoice</h2>
        </div>
        <div>
          <img src="images/close.svg" alt="close" id="close_btn" onclick="closeadd()">
        </div>
      </div>
      <form action="add" method="get" name="addinvoiceform" id="addinvoiceform">
        <div class="invoicedetails">
          <div class="row">
            <div class="part" style="width: 50%;">
              <div class="name">
                <h2>Customer Name <span style="color: #FF5B5B;">*</span></h2>
              </div>
              <div class="inputbox">
                <input type="text" class="inputtext" id="customer_name" placeholder="Jessica" onkeyup="success()" name="customer_name" style="margin-left:35px">
              </div>
            </div>
            <div class="part" style="width: 50%;">
              <div class="name">
                <h2 style="margin-right: 80px;">Due Date <span style="color: #FF5B5B;">*</span></h2>
              </div>
              <div class="inputbox">
                <input type="date" class="inputtext" id="duedate" onkeyup="success()" name="duedate" value=" ">
              </div>
            </div>
          </div>

          <div class="roww">
            <div class="side">
              <div class="col">
                <div class="name">
                  <h2 style="margin-right: 46px;">Customer No <span style="color: #FF5B5B;">*</span></h2>
                </div>
                <div class="inputbox">
                  <input type="text" class="inputtext" id="customer_no" placeholder="" onkeyup="success()" name="customer_no" >
                </div>
              </div>
              <div class="col">
                <div class="name">
                  <h2 style="margin-right: 70px;">Invoice No <span style="color: #FF5B5B;">*</span></h2>
                </div>
                <div class="inputbox">
                  <input type="text" class="inputtext" id="invoice_no" placeholder="" onkeyup="success()" name="invoice_no" >
                </div>
              </div>
              <div class="col">
                <div class="name">
                  <h2 style="margin-right: 27px;">Invoice Amount <span style="color: #FF5B5B;">*</span></h2>
                </div>
                <div class="inputbox">
                  <input type="text" class="inputtext" id="invoice_amount" placeholder="" onkeyup="success()" name="invoice_amount" >
                </div>
              </div>
            </div>
            <div class="otherside">
              <div class="col" style="margin-top: 30px;">
                <div class="name">
                  <h2 style="margin-right: 128px;">Notes</h2>
                </div>
                <div class="inputbox">
                  <input type="text" class="inputtext" id="notes" placeholder="" onkeyup="success()" name="notes" style="height: 191px;">
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="addfooter"> 
          <div>
            <h2 onclick="closeadd()" style="cursor:pointer;">Cancel</h2>
          </div>
          <div>
            <button type="submit" id="addbtn" disabled onclick="addformm()">Add</button>
          </div>

          <div>
            <button type="button" id="clearbtn" onclick="clearform()">Clear</button>
          </div>
        </div> 
      </form>
    </div>

    <!-- Footer -->
    <div class="footer_part" style="position:fixed; bottom:0; left:0; width:100%; height:60px; background:#34495e; color:white; display:flex; align-items:center; justify-content:center; font-size:1em; z-index:999;">
      &copy; 2025 White Wolf Products. Developed by Farhan. All rights reserved. | Contact: farhanmallick00@gmail.com
    </div>

</body>
</html>
