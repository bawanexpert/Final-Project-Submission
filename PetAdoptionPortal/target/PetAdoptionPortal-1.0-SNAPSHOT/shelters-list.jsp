<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/LoginServlet");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shelters - Pet Adoption Portal</title>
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
            padding-bottom: 15px;
            border-bottom: 3px solid #667eea;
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
        
        .btn-outline {
            background: white;
            border: 2px solid #667eea;
            color: #667eea;
        }
        
        .btn-outline:hover {
            background: #f8f9fa;
        }
        
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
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
            height: 180px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 70px;
        }
        
        .card-content {
            padding: 25px;
        }
        
        .card-content h3 {
            margin-bottom: 15px;
            color: #2d3748;
            font-size: 24px;
        }
        
        .card-content p {
            color: #718096;
            margin-bottom: 8px;
            line-height: 1.6;
        }
        
        .card-content strong {
            color: #4a5568;
        }
        
        .capacity-bar {
            margin-top: 15px;
            background: #e2e8f0;
            border-radius: 10px;
            height: 10px;
            overflow: hidden;
        }
        
        .capacity-fill {
            height: 100%;
            background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);
            border-radius: 10px;
        }
        
        .capacity-text {
            font-size: 14px;
            color: #718096;
            margin-top: 5px;
        }
        
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            color: #718096;
            background: #f8f9fa;
            border-radius: 15px;
            margin: 40px 0;
        }
        
        .empty-state-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }
        
        .table-placeholder {
            background: white;
            border: 1px solid #e9ecef;
            border-radius: 10px;
            overflow: hidden;
            margin: 20px 0;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th {
            background: #f8f9fa;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            color: #2d3748;
            border-bottom: 2px solid #e9ecef;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }
        
        .kpi-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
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
            margin-bottom: 10px;
            opacity: 0.9;
        }
        
        .kpi-card .value {
            font-size: 36px;
            font-weight: bold;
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
                <li><a href="shelters-list.jsp" class="active">Shelters</a></li>
                <li><a href="adoptions-list.jsp">Adoptions</a></li>
                <li><a href="events-list.jsp">Events</a></li>
            </ul>
        </nav>
        
        <main>
            <div class="page-header">
                <h2>Animal Shelters</h2>
                <p class="page-description">Browse all registered animal shelters and rescue organizations</p>
            </div>
            
            <div class="kpi-grid">
                <div class="kpi-card">
                    <h3>Total Shelters</h3>
                    <div class="value">3</div>
                </div>
                <div class="kpi-card">
                    <h3>Total Capacity</h3>
                    <div class="value">125</div>
                </div>
                <div class="kpi-card">
                    <h3>Available Space</h3>
                    <div class="value">27</div>
                </div>
                <div class="kpi-card">
                    <h3>Adoption Rate</h3>
                    <div class="value">84%</div>
                </div>
            </div>
            
            <div class="action-buttons">
                <a href="#" class="btn-primary">+ Add New Shelter</a>
                <a href="<%= request.getContextPath() %>/DashboardServlet" class="btn-primary btn-outline">Back to Dashboard</a>
            </div>
            
            <div class="card-grid">
                <div class="card">
                    <div class="card-image">🏠</div>
                    <div class="card-content">
                        <h3>Happy Paws Shelter</h3>
                        <p><strong>📍 Location:</strong> 123 Main St, Springfield</p>
                        <p><strong>📞 Phone:</strong> (555) 123-4567</p>
                        <p><strong>📧 Email:</strong> info@happypaws.com</p>
                        <p><strong>⏰ Hours:</strong> Mon-Fri 9AM-5PM</p>
                        <div class="capacity-bar">
                            <div class="capacity-fill" style="width: 76%"></div>
                        </div>
                        <div class="capacity-text">
                            <strong>Capacity:</strong> 38/50 pets (76% full)
                        </div>
                        <div class="action-buttons" style="margin-top: 20px;">
                            <a href="#" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">View Details</a>
                            <a href="#" class="btn-primary btn-secondary" style="padding: 10px 20px; font-size: 14px;">Edit</a>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-image">🏠</div>
                    <div class="card-content">
                        <h3>City Animal Rescue</h3>
                        <p><strong>📍 Location:</strong> 456 Oak Ave, Downtown</p>
                        <p><strong>📞 Phone:</strong> (555) 234-5678</p>
                        <p><strong>📧 Email:</strong> contact@cityrescue.com</p>
                        <p><strong>⏰ Hours:</strong> Mon-Sun 8AM-6PM</p>
                        <div class="capacity-bar">
                            <div class="capacity-fill" style="width: 83%"></div>
                        </div>
                        <div class="capacity-text">
                            <strong>Capacity:</strong> 62/75 pets (83% full)
                        </div>
                        <div class="action-buttons" style="margin-top: 20px;">
                            <a href="#" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">View Details</a>
                            <a href="#" class="btn-primary btn-secondary" style="padding: 10px 20px; font-size: 14px;">Edit</a>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-image">🏠</div>
                    <div class="card-content">
                        <h3>Second Chance Shelter</h3>
                        <p><strong>📍 Location:</strong> 789 Pine Rd, Suburbs</p>
                        <p><strong>📞 Phone:</strong> (555) 345-6789</p>
                        <p><strong>📧 Email:</strong> info@secondchance.org</p>
                        <p><strong>⏰ Hours:</strong> Tue-Sat 10AM-4PM</p>
                        <div class="capacity-bar">
                            <div class="capacity-fill" style="width: 65%"></div>
                        </div>
                        <div class="capacity-text">
                            <strong>Capacity:</strong> 26/40 pets (65% full)
                        </div>
                        <div class="action-buttons" style="margin-top: 20px;">
                            <a href="#" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">View Details</a>
                            <a href="#" class="btn-primary btn-secondary" style="padding: 10px 20px; font-size: 14px;">Edit</a>
                        </div>
                    </div>
                </div>
            </div>
            
            <div style="margin-top: 40px;">
                <h3 style="color: #2d3748; margin-bottom: 20px;">All Shelters - Table View</h3>
                <div class="table-placeholder">
                    <table>
                        <thead>
                            <tr>
                                <th>Shelter Name</th>
                                <th>Location</th>
                                <th>Phone</th>
                                <th>Capacity</th>
                                <th>Current Pets</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Happy Paws Shelter</td>
                                <td>123 Main St, City</td>
                                <td>(555) 123-4567</td>
                                <td>50</td>
                                <td>38</td>
                                <td>
                                    <a href="#" class="btn-primary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">View</a>
                                    <a href="#" class="btn-primary btn-secondary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">Edit</a>
                                </td>
                            </tr>
                            <tr>
                                <td>City Animal Rescue</td>
                                <td>456 Oak Ave, Downtown</td>
                                <td>(555) 234-5678</td>
                                <td>75</td>
                                <td>62</td>
                                <td>
                                    <a href="#" class="btn-primary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">View</a>
                                    <a href="#" class="btn-primary btn-secondary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">Edit</a>
                                </td>
                            </tr>
                            <tr>
                                <td>Second Chance Shelter</td>
                                <td>789 Pine Rd, Suburbs</td>
                                <td>(555) 345-6789</td>
                                <td>40</td>
                                <td>26</td>
                                <td>
                                    <a href="#" class="btn-primary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">View</a>
                                    <a href="#" class="btn-primary btn-secondary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">Edit</a>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>
</body>
</html>