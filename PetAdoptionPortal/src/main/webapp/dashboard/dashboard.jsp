<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/LoginServlet");
        return;
    }
    
    // Get KPI values
    Integer totalPets = (Integer) request.getAttribute("totalPets");
    Integer availablePets = (Integer) request.getAttribute("availablePets");
    Integer adoptedPets = (Integer) request.getAttribute("adoptedPets");
    Integer pendingAdoptions = (Integer) request.getAttribute("pendingAdoptions");
    
    // Default to 0 if null
    if (totalPets == null) totalPets = 0;
    if (availablePets == null) availablePets = 0;
    if (adoptedPets == null) adoptedPets = 0;
    if (pendingAdoptions == null) pendingAdoptions = 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Pet Adoption Portal</title>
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
        
        .welcome-text {
            color: #718096;
            font-size: 18px;
        }
        
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin: 30px 0;
        }
        
        .kpi-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }
        
        .kpi-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        }
        
        .kpi-card:nth-child(2) {
            background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);
        }
        
        .kpi-card:nth-child(3) {
            background: linear-gradient(135deg, #ed8936 0%, #dd6b20 100%);
        }
        
        .kpi-card:nth-child(4) {
            background: linear-gradient(135deg, #f56565 0%, #e53e3e 100%);
        }
        
        .kpi-card h3 {
            font-size: 16px;
            margin-bottom: 15px;
            opacity: 0.95;
            font-weight: 600;
        }
        
        .kpi-card .value {
            font-size: 48px;
            font-weight: bold;
            margin-bottom: 10px;
        }
        
        .kpi-card .label {
            font-size: 14px;
            opacity: 0.9;
        }
        
        .quick-actions {
            margin-top: 40px;
            background: #f8f9fa;
            padding: 30px;
            border-radius: 15px;
        }
        
        .quick-actions h3 {
            color: #2d3748;
            margin-bottom: 20px;
            font-size: 24px;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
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
        
        .info-box {
            background: #e6f2ff;
            border-left: 4px solid #667eea;
            padding: 20px;
            border-radius: 8px;
            margin: 30px 0;
        }
        
        .info-box p {
            color: #2d3748;
            line-height: 1.6;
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
                <h2>Dashboard</h2>
                <p class="welcome-text">Overview of pet adoption activities and statistics</p>
            </div>
            
            <div class="kpi-grid">
                <div class="kpi-card">
                    <h3>Total Pets</h3>
                    <div class="value"><%= totalPets %></div>
                    <div class="label">All registered pets</div>
                </div>
                
                <div class="kpi-card">
                    <h3>Available for Adoption</h3>
                    <div class="value"><%= availablePets %></div>
                    <div class="label">Ready to find homes</div>
                </div>
                
                <div class="kpi-card">
                    <h3>Successfully Adopted</h3>
                    <div class="value"><%= adoptedPets %></div>
                    <div class="label">Found forever homes</div>
                </div>
                
                <div class="kpi-card">
                    <h3>Pending Applications</h3>
                    <div class="value"><%= pendingAdoptions %></div>
                    <div class="label">Awaiting review</div>
                </div>
            </div>
            
            <div class="info-box">
                <p><strong>🎉 Dashboard is Working!</strong> Your database is connected and displaying real-time statistics. The KPI values above are pulled directly from your database.</p>
            </div>
            
            <div class="quick-actions">
                <h3>Quick Actions</h3>
                <div class="action-buttons">
                    <a href="<%= request.getContextPath() %>/PetCreateServlet" class="btn-primary">+ Add New Pet</a>
                    <a href="<%= request.getContextPath() %>/PetListServlet" class="btn-primary btn-secondary">Browse Pets</a>
                    <a href="#" class="btn-primary" style="background: #ed8936;">View Adoptions</a>
                </div>
            </div>
        </main>
    </div>
</body>
</html>