package controller;

import model.PetDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/PetDeleteServlet")
public class PetDeleteServlet extends HttpServlet {
    private PetDAO petDAO;
    
    @Override
    public void init() {
        petDAO = new PetDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("LoginServlet");
            return;
        }
        
        // Get pet ID from parameter
        String petIdStr = request.getParameter("id");
        
        if (petIdStr == null || petIdStr.trim().isEmpty()) {
            response.sendRedirect("PetListServlet");
            return;
        }
        
        try {
            int petId = Integer.parseInt(petIdStr);
            
            // Delete pet from database
            boolean deleted = petDAO.deletePet(petId);
            
            if (deleted) {
                // Redirect to list with success message
                HttpSession sess = request.getSession();
                sess.setAttribute("successMessage", "Pet deleted successfully!");
            } else {
                // Redirect with error message
                HttpSession sess = request.getSession();
                sess.setAttribute("errorMessage", "Failed to delete pet.");
            }
            
            response.sendRedirect("PetListServlet");
            
        } catch (NumberFormatException e) {
            response.sendRedirect("PetListServlet");
        }
    }
}