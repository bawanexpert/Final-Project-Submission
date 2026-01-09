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

@WebServlet("/PetUpdateServlet")
public class PetUpdateServlet extends HttpServlet {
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
                // Get list of shelters for dropdown
                List<Map<String, Object>> shelters = petDAO.getAllShelters();
                request.setAttribute("shelters", shelters);
                request.setAttribute("pet", pet);
                request.getRequestDispatcher("pets/edit.jsp").forward(request, response);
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
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("LoginServlet");
            return;
        }
        
        // Get pet ID
        String petIdStr = request.getParameter("petId");
        if (petIdStr == null || petIdStr.trim().isEmpty()) {
            response.sendRedirect("PetListServlet");
            return;
        }
        
        int petId = Integer.parseInt(petIdStr);
        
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
            Pet pet = petDAO.getPetById(petId);
            List<Map<String, Object>> shelters = petDAO.getAllShelters();
            request.setAttribute("shelters", shelters);
            request.setAttribute("pet", pet);
            request.getRequestDispatcher("pets/edit.jsp").forward(request, response);
            return;
        }
        
        // Create Pet object
        Pet pet = new Pet();
        pet.setPetId(petId);
        pet.setName(name);
        pet.setSpecies(species);
        pet.setBreed(breed);
        
        // Parse age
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
        pet.setStatus(status);
        
        // Update in database
        boolean updated = petDAO.updatePet(pet);
        
        if (updated) {
            response.sendRedirect("PetDetailsServlet?id=" + petId);
        } else {
            request.setAttribute("errorMessage", "Failed to update pet. Please try again.");
            List<Map<String, Object>> shelters = petDAO.getAllShelters();
            request.setAttribute("shelters", shelters);
            request.setAttribute("pet", pet);
            request.getRequestDispatcher("pets/edit.jsp").forward(request, response);
        }
    }
}