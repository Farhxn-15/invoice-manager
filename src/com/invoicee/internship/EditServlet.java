package com.invoicee.internship;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EditServlet")
public class EditServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public EditServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String invoiceId = request.getParameter("invoice_id");  // For submitted update form
        String id = request.getParameter("id");                  // For showing edit form (from table row click)

        // Defensive: If both invoiceId and id are null or empty, redirect or error
        if ((invoiceId == null || invoiceId.trim().isEmpty()) && (id == null || id.trim().isEmpty())) {
            response.sendRedirect("index.jsp");  // Or show error page
            return;
        }

        String url = "jdbc:mysql://mysql-invoicemanager.alwaysdata.net:3306/invoicemanager_invoice?useSSL=false&serverTimezone=UTC";
        String username = "425244";
        String password = "Farhan@12345";

        Connection connect = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connect = DriverManager.getConnection(url, username, password);

            if (invoiceId == null || invoiceId.trim().isEmpty()) {
                // STEP 1: Display Edit Form - load invoice details by 'id'

                String query = "SELECT total_open_amount, Notes FROM invoice_data WHERE invoice_id = ?";
                try (PreparedStatement ps = connect.prepareStatement(query)) {
                    ps.setString(1, id);
                    try (ResultSet res = ps.executeQuery()) {
                        if (res.next()) {
                            float invoiceAmt = res.getFloat("total_open_amount");
                            String notes = res.getString("Notes");

                            // Pass data to editdetail.jsp
                            request.setAttribute("idd", id);
                            request.setAttribute("invoiceamt", invoiceAmt);
                            request.setAttribute("notes", notes);

                            request.getRequestDispatcher("editdetail.jsp").forward(request, response);
                        } else {
                            // Invoice not found - redirect or show message
                            System.out.println("Invoice not found for id: " + id);
                            response.sendRedirect("index.jsp");
                        }
                    }
                }

            } else {
                // STEP 2: Handle the form submission - update invoice data

                String invoiceAmt = request.getParameter("invoice_amt");
                String notes = request.getParameter("note");

                String updateQuery = "UPDATE invoice_data SET total_open_amount = ?, Notes = ? WHERE invoice_id = ?";
                try (PreparedStatement ps = connect.prepareStatement(updateQuery)) {
                    ps.setString(1, invoiceAmt);
                    ps.setString(2, notes);
                    ps.setString(3, invoiceId);

                    int rowsUpdated = ps.executeUpdate();

                    if (rowsUpdated > 0) {
                        System.out.println("Updated invoice_id: " + invoiceId);
                    } else {
                        System.out.println("No invoice found to update with id: " + invoiceId);
                    }
                    response.sendRedirect("index.jsp");
                }
            }

        } catch (Exception e) {
            System.out.println("Error in EditServlet: " + e);
            // Optionally, forward to an error page or show error details
            // response.sendError(500, "Internal Server Error");
        } finally {
            try {
                if (connect != null)
                    connect.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
