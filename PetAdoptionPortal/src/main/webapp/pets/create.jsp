<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, java.util.List, java.util.Map" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/LoginServlet");
        return;
    }
    
    // Get shelters list for dropdown
    List<Map<String, Object>> shelters = (List<Map<String, Object>>) request.getAttribute("shelters");
    
    // Get error message if any
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Pet - Pet Adoption Portal</title>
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
        
        .form-container {
            max-width: 800px;
            background: #f8f9fa;
            padding: 40px;
            border-radius: 15px;
            margin: 20px 0;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2d3748;
        }
        
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e0;
            border-radius: 6px;
            font-size: 14px;
            font-family: inherit;
        }
        
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .error-message {
            background: #fed7d7;
            color: #c53030;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 30px;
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
            border: none;
            cursor: pointer;
        }
        
        .btn-primary:hover {
            background: #5568d3;
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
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
                <h2>Add New Pet</h2>
                <p class="page-description">Register a new pet for adoption</p>
            </div>
            
            <% if (errorMessage != null) { %>
                <div class="error-message">
                    ❌ <%= errorMessage %>
                </div>
            <% } %>
            
            <div class="form-container">
                <form action="<%= request.getContextPath() %>/PetCreateServlet" method="post">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="name">Pet Name *</label>
                            <input type="text" id="name" name="name" required placeholder="Enter pet name">
                        </div>
                        
                        <div class="form-group">
                            <label for="species">Species *</label>
                            <select id="species" name="species" required>
                                <option value="">Select species</option>
                                <option value="Dog">Dog</option>
                                <option value="Cat">Cat</option>
                                <option value="Bird">Bird</option>
                                <option value="Rabbit">Rabbit</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="breed">Breed</label>
                            <input type="text" id="breed" name="breed" placeholder="Enter breed">
                        </div>
                        
                        <div class="form-group">
                            <label for="age">Age (years)</label>
                            <input type="number" id="age" name="age" min="0" placeholder="Enter age">
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="gender">Gender</label>
                            <select id="gender" name="gender">
                                <option value="">Select gender</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="color">Color</label>
                            <input type="text" id="color" name="color" placeholder="Enter color">
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="size">Size</label>
                            <select id="size" name="size">
                                <option value="">Select size</option>
                                <option value="Small">Small</option>
                                <option value="Medium">Medium</option>
                                <option value="Large">Large</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="shelterId">Shelter</label>
                            <select id="shelterId" name="shelterId">
                                <option value="">Select shelter</option>
                                <% if (shelters != null) {
                                    for (Map<String, Object> shelter : shelters) { %>
                                        <option value="<%= shelter.get("id") %>"><%= shelter.get("name") %></option>
                                    <% }
                                } %>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="status">Status</label>
                        <select id="status" name="status">
                            <option value="Available" selected>Available</option>
                            <option value="Pending">Pending</option>
                            <option value="Adopted">Adopted</option>
                            <option value="Not_Available">Not Available</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="description">Description</label>
                        <textarea id="description" name="description" rows="4" placeholder="Enter pet description and personality"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="medicalHistory">Medical History</label>
                        <textarea id="medicalHistory" name="medicalHistory" rows="3" placeholder="Enter medical history and vaccination details"></textarea>
                    </div>
                    
                    <div class="action-buttons">
                        <button type="submit" class="btn-primary">Save Pet</button>
                        <a href="<%= request.getContextPath() %>/PetListServlet" class="btn-primary btn-outline">Cancel</a>
                    </div>
                </form>
            </div>
        </main>
    </div>
</body>
</html>