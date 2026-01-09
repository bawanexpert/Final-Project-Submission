package controller;

import model.Pet;
import model.PetDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/PetDetailsServlet")
public class PetDetailsServlet extends HttpServlet {
    private PetDAO petDAO;
    
    @Override
    public void init() {
        petDAO = new PetDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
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
            Pet pet = petDAO.getPetById(petId);
            
            if (pet != null) {
                request.setAttribute("pet", pet);
                request.getRequestDispatcher("pets/details.jsp").forward(request, response);
            } else {
                response.sendRedirect("PetListServlet");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("PetListServlet");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}