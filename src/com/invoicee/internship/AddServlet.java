package com.invoicee.internship;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddServlet")
public class AddServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Retrieve parameters from form
        String customer_name = request.getParameter("customer_name");
        String duedateStr = request.getParameter("duedate"); // Expecting "yyyy-MM-dd"
        String customer_no = request.getParameter("customer_no");
        String invoice_no = request.getParameter("invoice_no");
        String invoice_amount = request.getParameter("invoice_amount");
        String notes = request.getParameter("notes");

        Connection connect = null;
        PreparedStatement st = null;

        try {
            // MySQL connection details
            String dbUrl = "jdbc:mysql://mysql-invoicemanager.alwaysdata.net:3306/invoicemanager_invoice?useSSL=false&serverTimezone=UTC";
String dbUser = "425244";
String dbPass = "Farhan@12345";

Class.forName("com.mysql.cj.jdbc.Driver");
connect = DriverManager.getConnection(dbUrl, dbUser, dbPass);

            String insertSQL = "INSERT INTO invoice_data (name_customer, cust_number, invoice_id, total_open_amount, due_in_date, Notes) VALUES (?, ?, ?, ?, ?, ?)";

            st = connect.prepareStatement(insertSQL);

            // Set parameters for insertion
            st.setString(1, customer_name);
            st.setString(2, customer_no);
            st.setString(3, invoice_no);
            st.setString(4, invoice_amount);

            // Convert duedate string to java.sql.Date, or null if empty
            if (duedateStr != null && !duedateStr.trim().isEmpty()) {
                Date sqlDueDate = Date.valueOf(duedateStr);
                st.setDate(5, sqlDueDate);
            } else {
                st.setDate(5, null);
            }

            st.setString(6, notes);

            int rowsAffected = st.executeUpdate();

            if (rowsAffected > 0) {
                System.out.println("Added Successfully");
                // Forward back to index.jsp
                request.getRequestDispatcher("index.jsp").forward(request, response);
            } else {
                // If no rows inserted for some reason, send error
                response.getWriter().println("Error: Unable to add invoice record.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try {
                if (st != null)
                    st.close();
                if (connect != null)
                    connect.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    // Forward POST requests to doGet
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
