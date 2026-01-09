<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, model.Pet" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/LoginServlet");
        return;
    }
    
    // Get pet details
    Pet pet = (Pet) request.getAttribute("pet");
    if (pet == null) {
        response.sendRedirect(request.getContextPath() + "/PetListServlet");
        return;
    }
    
    // Determine emoji based on species
    String emoji = "🐾";
    if ("Dog".equals(pet.getSpecies())) emoji = "🐕";
    else if ("Cat".equals(pet.getSpecies())) emoji = "🐈";
    else if ("Bird".equals(pet.getSpecies())) emoji = "🦜";
    else if ("Rabbit".equals(pet.getSpecies())) emoji = "🐰";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pet Details - Pet Adoption Portal</title>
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
        
        .pet-header {
            display: flex;
            align-items: center;
            gap: 30px;
            margin-bottom: 40px;
        }
        
        .pet-emoji {
            font-size: 120px;
            min-width: 150px;
            text-align: center;
        }
        
        .pet-title h3 {
            font-size: 32px;
            color: #2d3748;
            margin-bottom: 10px;
        }
        
        .status-badge {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 16px;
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
        
        .detail-section {
            background: #f8f9fa;
            padding: 25px;
            border-radius: 15px;
            margin: 20px 0;
        }
        
        .detail-section h3 {
            color: #2d3748;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #667eea;
            font-size: 22px;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        
        .info-item {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .info-item strong {
            display: block;
            color: #4a5568;
            margin-bottom: 8px;
            font-size: 14px;
        }
        
        .info-item span {
            color: #2d3748;
            font-size: 18px;
            font-weight: 500;
        }
        
        .description-box {
            background: white;
            padding: 25px;
            border-radius: 10px;
            margin: 20px 0;
            line-height: 1.6;
            color: #4a5568;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 40px;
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
        }
        
        .btn-danger:hover {
            background: #e53e3e;
        }
        
        .btn-outline {
            background: white;
            border: 2px solid #667eea;
            color: #667eea;
        }
        
        .btn-outline:hover {
            background: #f8f9fa;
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
                <h2>Pet Details</h2>
                <p class="page-description">Complete information about this pet</p>
            </div>
            
            <div class="pet-header">
                <div class="pet-emoji"><%= emoji %></div>
                <div class="pet-title">
                    <h3><%= pet.getName() %></h3>
                    <% 
                        String statusClass = "status-available";
                        if ("Pending".equals(pet.getStatus())) statusClass = "status-pending";
                        else if ("Adopted".equals(pet.getStatus())) statusClass = "status-adopted";
                    %>
                    <span class="status-badge <%= statusClass %>"><%= pet.getStatus() %></span>
                </div>
            </div>
            
            <div class="detail-section">
                <h3>Basic Information</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <strong>Pet Name</strong>
                        <span><%= pet.getName() %></span>
                    </div>
                    <div class="info-item">
                        <strong>Species</strong>
                        <span><%= pet.getSpecies() %></span>
                    </div>
                    <div class="info-item">
                        <strong>Breed</strong>
                        <span><%= pet.getBreed() != null ? pet.getBreed() : "Not specified" %></span>
                    </div>
                    <div class="info-item">
                        <strong>Age</strong>
                        <span><%= pet.getAge() != null ? pet.getAge() + " years" : "Unknown" %></span>
                    </div>
                    <div class="info-item">
                        <strong>Gender</strong>
                        <span><%= pet.getGender() != null ? pet.getGender() : "Unknown" %></span>
                    </div>
                    <div class="info-item">
                        <strong>Color</strong>
                        <span><%= pet.getColor() != null ? pet.getColor() : "Not specified" %></span>
                    </div>
                    <div class="info-item">
                        <strong>Size</strong>
                        <span><%= pet.getSize() != null ? pet.getSize() : "Not specified" %></span>
                    </div>
                    <div class="info-item">
                        <strong>Status</strong>
                        <span><%= pet.getStatus() %></span>
                    </div>
                </div>
            </div>
            
            <div class="detail-section">
                <h3>Shelter Information</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <strong>Shelter Name</strong>
                        <span><%= pet.getShelterName() != null ? pet.getShelterName() : "No shelter assigned" %></span>
                    </div>
                    <div class="info-item">
                        <strong>Registered On</strong>
                        <span><%= pet.getCreatedAt() != null ? pet.getCreatedAt().toString() : "Unknown" %></span>
                    </div>
                </div>
            </div>
            
            <% if (pet.getDescription() != null && !pet.getDescription().trim().isEmpty()) { %>
            <div class="detail-section">
                <h3>Description</h3>
                <div class="description-box">
                    <%= pet.getDescription() %>
                </div>
            </div>
            <% } %>
            
            <% if (pet.getMedicalHistory() != null && !pet.getMedicalHistory().trim().isEmpty()) { %>
            <div class="detail-section">
                <h3>Medical History</h3>
                <div class="description-box">
                    <%= pet.getMedicalHistory() %>
                </div>
            </div>
            <% } %>
            
            <div class="action-buttons">
                <a href="<%= request.getContextPath() %>/PetUpdateServlet?id=<%= pet.getPetId() %>" class="btn-primary">Edit Pet</a>
                <form action="<%= request.getContextPath() %>/PetDeleteServlet" method="post" style="display: inline;">
                    <input type="hidden" name="id" value="<%= pet.getPetId() %>">
                    <button type="submit" class="btn-primary btn-danger" onclick="return confirm('Are you sure you want to delete this pet?')">Delete Pet</button>
                </form>
                <a href="<%= request.getContextPath() %>/PetListServlet" class="btn-primary btn-outline">Back to List</a>
            </div>
        </main>
    </div>
</body>
</html>