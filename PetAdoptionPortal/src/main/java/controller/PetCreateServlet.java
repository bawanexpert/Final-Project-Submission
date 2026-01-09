package controller;

import model.Pet;
import model.PetDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/PetCreateServlet")
public class PetCreateServlet extends HttpServlet {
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
        
        // Get list of shelters for dropdown
        List<Map<String, Object>> shelters = petDAO.getAllShelters();
        request.setAttribute("shelters", shelters);
        
        // Forward to create form
        request.getRequestDispatcher("pets/create.jsp").forward(request, response);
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
        
        // Get form data
        String name = request.getParameter("name");
        String species = request.getParameter("species");
        String breed = request.getParameter("breed");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String color = request.getParameter("color");
        String size = request.getParameter("size");
        String shelterIdStr = request.getParameter("shelterId");
        String description = request.getParameter("description");
        String medicalHistory = request.getParameter("medicalHistory");
        String status = request.getParameter("status");
        
        // Validation
        StringBuilder errors = new StringBuilder();
        
        if (name == null || name.trim().isEmpty()) {
            errors.append("Pet name is required. ");
        }
        if (species == null || species.trim().isEmpty()) {
            errors.append("Species is required. ");
        }
        
        // If validation errors exist
        if (errors.length() > 0) {
            request.setAttribute("errorMessage", errors.toString());
            List<Map<String, Object>> shelters = petDAO.getAllShelters();
            request.setAttribute("shelters", shelters);
            request.getRequestDispatcher("pets/create.jsp").forward(request, response);
            return;
        }
        
        // Create Pet object
        Pet pet = new Pet();
        pet.setName(name);
        pet.setSpecies(species);
        pet.setBreed(breed);
        
        // Parse age (handle empty/null)
        if (ageStr != null && !ageStr.trim().isEmpty()) {
            try {
                pet.setAge(Integer.parseInt(ageStr));
            } catch (NumberFormatException e) {
                pet.setAge(null);
            }
        }
        
        pet.setGender(gender);
        pet.setColor(color);
        pet.setSize(size);
        
        // Parse shelter ID
        if (shelterIdStr != null && !shelterIdStr.trim().isEmpty()) {
            try {
                pet.setShelterId(Integer.parseInt(shelterIdStr));
            } catch (NumberFormatException e) {
                pet.setShelterId(null);
            }
        }
        
        pet.setDescription(description);
        pet.setMedicalHistory(medicalHistory);
        pet.setStatus(status != null ? status : "Available");
        
        // Save to database
        boolean created = petDAO.createPet(pet);
        
        if (created) {
            response.sendRedirect("PetListServlet");
        } else {
            request.setAttribute("errorMessage", "Failed to create pet. Please try again.");
            List<Map<String, Object>> shelters = petDAO.getAllShelters();
            request.setAttribute("shelters", shelters);
            request.getRequestDispatcher("pets/create.jsp").forward(request, response);
        }
    }
}