package controller;

import model.User;
import model.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.regex.Pattern;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO;
    private static final Pattern EMAIL_PATTERN = 
        Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
    
    @Override
    public void init() {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("auth/register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String phone = request.getParameter("phone");
        String userType = request.getParameter("userType");
        
        // Server-side validation
        StringBuilder errors = new StringBuilder();
        
        // Required fields validation
        if (fullName == null || fullName.trim().isEmpty()) {
            errors.append("Full name is required. ");
        }
        if (email == null || email.trim().isEmpty()) {
            errors.append("Email is required. ");
        }
        if (password == null || password.trim().isEmpty()) {
            errors.append("Password is required. ");
        }
        if (phone == null || phone.trim().isEmpty()) {
            errors.append("Phone number is required. ");
        }
        if (userType == null || userType.trim().isEmpty()) {
            errors.append("User type is required. ");
        }
        
        // Email format validation
        if (email != null && !EMAIL_PATTERN.matcher(email).matches()) {
            errors.append("Invalid email format. ");
        }
        
        // Password validation
        if (password != null && password.length() < 6) {
            errors.append("Password must be at least 6 characters. ");
        }
        
        // Password confirmation
        if (password != null && !password.equals(confirmPassword)) {
            errors.append("Passwords do not match. ");
        }
        
        // Check if email already exists
        if (email != null && userDAO.emailExists(email)) {
            errors.append("Email already registered. ");
        }
        
        // If validation errors exist, return to registration page
        if (errors.length() > 0) {
            request.setAttribute("errorMessage", errors.toString());
            request.setAttribute("fullName", fullName);
            request.setAttribute("email", email);
            request.setAttribute("phone", phone);
            request.setAttribute("userType", userType);
            request.getRequestDispatcher("auth/register.jsp").forward(request, response);
            return;
        }
        
        // Create new user
        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        newUser.setPassword(password);
        newUser.setPhone(phone);
        newUser.setUserType(userType);
        
        // Save to database
        boolean registered = userDAO.registerUser(newUser);
        
        if (registered) {
            request.setAttribute("successMessage", 
                "Registration successful! Please login with your credentials.");
            request.getRequestDispatcher("auth/login.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Registration failed. Please try again.");
            request.getRequestDispatcher("auth/register.jsp").forward(request, response);
        }
    }
}