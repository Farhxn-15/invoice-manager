package com.invoicee.internship;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String[] ids = request.getParameterValues("id");
        if (ids == null || ids.length == 0) {
            // No IDs provided, redirect back or handle accordingly
            response.sendRedirect("index.jsp");
            return;
        }

        String url = "jdbc:mysql://mysql-invoicemanager.alwaysdata.net:3306/invoicemanager_invoice?useSSL=false&serverTimezone=UTC";
        String username = "425244";
        String password = "Farhan@12345";

        Connection connect = null; // Declare before use
        PreparedStatement pstmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connect = DriverManager.getConnection(url, username, password);

            // Use PreparedStatement with parameter placeholder
            String sql = "DELETE FROM invoice_data WHERE invoice_id = ?";
            pstmt = connect.prepareStatement(sql);

            for (String idStr : ids) {
                try {
                    int id = Integer.parseInt(idStr);
                    pstmt.setInt(1, id);
                    int rowsAffected = pstmt.executeUpdate();
                    if (rowsAffected > 0) {
                        System.out.println("Deleted invoice_id: " + id);
                    } else {
                        System.out.println("No invoice found with invoice_id: " + id);
                    }
                } catch (NumberFormatException nfe) {
                    System.out.println("Invalid invoice_id format: " + idStr);
                    // You can continue or throw exception based on your logic
                }
            }

            response.sendRedirect("index.jsp");

        } catch (Exception e) {
            System.out.println("Error in DeleteServlet: " + e);
            // Optionally, send error message to response or redirect to an error page
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to delete invoice(s).");
        } finally {
            try {
                if (pstmt != null)
                    pstmt.close();
                if (connect != null)
                    connect.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
