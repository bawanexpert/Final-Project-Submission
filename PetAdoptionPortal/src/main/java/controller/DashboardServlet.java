package controller;

import model.PetDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {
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
        
        // Get KPI data from database
        Map<String, Integer> kpis = getKPIData();
        
        // Set attributes for JSP
        request.setAttribute("totalPets", kpis.get("totalPets"));
        request.setAttribute("availablePets", kpis.get("availablePets"));
        request.setAttribute("adoptedPets", kpis.get("adoptedPets"));
        request.setAttribute("pendingAdoptions", kpis.get("pendingAdoptions"));
        
        // Forward to dashboard page
        request.getRequestDispatcher("dashboard/dashboard.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    private Map<String, Integer> getKPIData() {
        Map<String, Integer> kpis = new HashMap<>();
        
        try {
            kpis.put("totalPets", petDAO.getTotalPetsCount());
            kpis.put("availablePets", petDAO.getAvailablePetsCount());
            kpis.put("adoptedPets", petDAO.getAdoptedPetsCount());
            kpis.put("pendingAdoptions", petDAO.getPendingAdoptionsCount());
        } catch (Exception e) {
            e.printStackTrace();
            // Set default values if database query fails
            kpis.put("totalPets", 0);
            kpis.put("availablePets", 0);
            kpis.put("adoptedPets", 0);
            kpis.put("pendingAdoptions", 0);
        }
        
        return kpis;
    }
}