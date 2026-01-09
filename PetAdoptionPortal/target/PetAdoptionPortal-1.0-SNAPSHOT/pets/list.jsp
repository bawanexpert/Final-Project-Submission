<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, model.Pet, java.util.List" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/LoginServlet");
        return;
    }
    
    // Get pets list
    List<Pet> pets = (List<Pet>) request.getAttribute("pets");
    
    // Get success/error messages
    String successMessage = (String) session.getAttribute("successMessage");
    String errorMessage = (String) session.getAttribute("errorMessage");
    
    // Clear messages after displaying
    if (successMessage != null) session.removeAttribute("successMessage");
    if (errorMessage != null) session.removeAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Pets - Pet Adoption Portal</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        
        header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        header h1 {
            font-size: 28px;
        }
        
        .user-info {
            display: flex;
            gap: 20px;
            align-items: center;
        }
        
        .btn {
            padding: 10px 20px;
            background: white;
            color: #667eea;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            display: inline-block;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255,255,255,0.3);
        }
        
        .btn-logout {
            background: transparent;
            border: 2px solid white;
            color: white;
        }
        
        nav {
            background: #f8f9fa;
            padding: 15px 30px;
            border-bottom: 2px solid #e9ecef;
        }
        
        nav ul {
            list-style: none;
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }
        
        nav a {
            text-decoration: none;
            color: #495057;
            font-weight: 600;
            padding: 8px 15px;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        nav a:hover, nav a.active {
            background: #667eea;
            color: white;
        }
        
        main {
            padding: 40px;
        }
        
        .page-header {
            margin-bottom: 30px;
        }
        
        .page-header h2 {
            color: #2d3748;
            font-size: 36px;
            margin-bottom: 10px;
        }
        
        .page-description {
            color: #718096;
            font-size: 18px;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        
        .btn-primary {
            padding: 15px 30px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.3s;
            display: inline-block;
            border: none;
            cursor: pointer;
        }
        
        .btn-primary:hover {
            background: #5568d3;
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }
        
        .btn-secondary {
            background: #48bb78;
        }
        
        .btn-secondary:hover {
            background: #38a169;
        }
        
        .btn-danger {
            background: #f56565;
            padding: 8px 16px;
            font-size: 14px;
        }
        
        .btn-danger:hover {
            background: #e53e3e;
        }
        
        .success-message {
            background: #c6f6d5;
            color: #22543d;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .error-message {
            background: #fed7d7;
            color: #c53030;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
            margin: 20px 0;
        }
        
        .card {
            background: white;
            border: 1px solid #e9ecef;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }
        
        .card-image {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            height: 200px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 80px;
        }
        
        .card-content {
            padding: 20px;
        }
        
        .card-content h3 {
            margin-bottom: 15px;
            color: #2d3748;
            font-size: 24px;
        }
        
        .card-content p {
            color: #718096;
            margin-bottom: 5px;
            line-height: 1.6;
        }
        
        .card-content strong {
            color: #4a5568;
        }
        
        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            margin-top: 10px;
        }
        
        .status-available {
            background: #c6f6d5;
            color: #22543d;
        }
        
        .status-pending {
            background: #ffd93d;
            color: #744210;
        }
        
        .status-adopted {
            background: #bee3f8;
            color: #2c5282;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #718096;
        }
        
        .empty-state-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>🐾 Pet Adoption Portal</h1>
            <div class="user-info">
                <span>Welcome, <strong><%= user.getFullName() %></strong>!</span>
                <form action="<%= request.getContextPath() %>/LogoutServlet" method="post" style="display: inline;">
                    <button type="submit" class="btn btn-logout">Logout</button>
                </form>
            </div>
        </header>
        
<nav>
    <ul>
        <li><a href="<%= request.getContextPath() %>/DashboardServlet">Dashboard</a></li>
        <li><a href="<%= request.getContextPath() %>/PetListServlet">Browse Pets</a></li>
        <li><a href="shelters-list.jsp">Shelters</a></li>
        <li><a href="adoptions-list.jsp">Adoptions</a></li>
        <li><a href="events-list.jsp">Events</a></li>
    </ul>
</nav>
        <main>
            <div class="page-header">
                <h2>Available Pets for Adoption</h2>
                <p class="page-description">Browse all pets looking for their forever homes</p>
            </div>
            
            <% if (successMessage != null) { %>
                <div class="success-message">
                    ✅ <%= successMessage %>
                </div>
            <% } %>
            
            <% if (errorMessage != null) { %>
                <div class="error-message">
                    ❌ <%= errorMessage %>
                </div>
            <% } %>
            
            <div class="action-buttons">
                <a href="<%= request.getContextPath() %>/PetCreateServlet" class="btn-primary">+ Add New Pet</a>
                <a href="<%= request.getContextPath() %>/DashboardServlet" class="btn-primary btn-secondary">Back to Dashboard</a>
            </div>
            
            <% if (pets != null && !pets.isEmpty()) { %>
                <div class="card-grid">
                    <% for (Pet pet : pets) { 
                        String emoji = "🐾";
                        if ("Dog".equals(pet.getSpecies())) emoji = "🐕";
                        else if ("Cat".equals(pet.getSpecies())) emoji = "🐈";
                        else if ("Bird".equals(pet.getSpecies())) emoji = "🦜";
                        else if ("Rabbit".equals(pet.getSpecies())) emoji = "🐰";
                        
                        String statusClass = "status-available";
                        if ("Pending".equals(pet.getStatus())) statusClass = "status-pending";
                        else if ("Adopted".equals(pet.getStatus())) statusClass = "status-adopted";
                    %>
                        <div class="card">
                            <div class="card-image"><%= emoji %></div>
                            <div class="card-content">
                                <h3><%= pet.getName() %></h3>
                                <p><strong>Species:</strong> <%= pet.getSpecies() %></p>
                                <p><strong>Breed:</strong> <%= pet.getBreed() != null ? pet.getBreed() : "Mixed" %></p>
                                <p><strong>Age:</strong> <%= pet.getAge() != null ? pet.getAge() + " years" : "Unknown" %></p>
                                <p><strong>Gender:</strong> <%= pet.getGender() != null ? pet.getGender() : "Unknown" %></p>
                                <p><strong>Shelter:</strong> <%= pet.getShelterName() != null ? pet.getShelterName() : "Unknown" %></p>
                                <span class="status-badge <%= statusClass %>"><%= pet.getStatus() %></span>
                                
                                <div class="action-buttons" style="margin-top: 20px;">
                                    <a href="<%= request.getContextPath() %>/PetDetailsServlet?id=<%= pet.getPetId() %>" class="btn-primary">View Details</a>
                                    <a href="<%= request.getContextPath() %>/PetUpdateServlet?id=<%= pet.getPetId() %>" class="btn-primary btn-secondary">Edit</a>
                                </div>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="empty-state">
                    <div class="empty-state-icon">🐾</div>
                    <h3>No Pets Available</h3>
                    <p>There are currently no pets registered in the system.</p>
                    <br>
                    <a href="<%= request.getContextPath() %>/PetCreateServlet" class="btn-primary">+ Add First Pet</a>
                </div>
            <% } %>
        </main>
    </div>
</body>
</html>