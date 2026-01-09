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
    <title>Adoptions - Pet Adoption Portal</title>
    <style>
        /* COPY ALL CSS FROM SHELTERS PAGE ABOVE */
        /* Just add these additional styles: */
        
        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
        }
        
        .status-pending {
            background: #ffd93d;
            color: #744210;
        }
        
        .status-approved {
            background: #48bb78;
            color: white;
        }
        
        .status-rejected {
            background: #f56565;
            color: white;
        }
        
        .status-completed {
            background: #667eea;
            color: white;
        }
        
        .status-review {
            background: #ed8936;
            color: white;
        }
        
        .chart-placeholder {
            background: #f8f9fa;
            border: 2px dashed #dee2e6;
            border-radius: 10px;
            padding: 40px;
            text-align: center;
            margin: 30px 0;
            color: #6c757d;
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
                <li><a href="adoptions-list.jsp" class="active">Adoptions</a></li>
                <li><a href="events-list.jsp">Events</a></li>
            </ul>
        </nav>
        
        <main>
            <div class="page-header">
                <h2>Adoption Applications</h2>
                <p class="page-description">View and manage all adoption applications</p>
            </div>
            
            <div class="kpi-grid">
                <div class="kpi-card">
                    <h3>Total Applications</h3>
                    <div class="value">18</div>
                </div>
                <div class="kpi-card">
                    <h3>Pending Review</h3>
                    <div class="value">5</div>
                </div>
                <div class="kpi-card">
                    <h3>Approved</h3>
                    <div class="value">9</div>
                </div>
                <div class="kpi-card">
                    <h3>This Month</h3>
                    <div class="value">12</div>
                </div>
            </div>
            
            <div class="chart-placeholder">
                <h3>📊 Adoption Status Distribution</h3>
                <p>Pie chart showing: Pending (5), Under Review (3), Approved (9), Completed (1)</p>
            </div>
            
            <div class="action-buttons">
                <a href="#" class="btn-primary">+ New Application</a>
                <a href="<%= request.getContextPath() %>/DashboardServlet" class="btn-primary btn-outline">Back to Dashboard</a>
            </div>
            
            <div class="table-placeholder">
                <table>
                    <thead>
                        <tr>
                            <th>Application ID</th>
                            <th>Adopter Name</th>
                            <th>Pet Name</th>
                            <th>Application Date</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>#ADT-001</td>
                            <td>John Smith</td>
                            <td>Max (Golden Retriever)</td>
                            <td>2025-11-20</td>
                            <td><span class="status-badge status-pending">Pending</span></td>
                            <td>
                                <a href="#" class="btn-primary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">View</a>
                                <a href="#" class="btn-primary btn-secondary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">Edit</a>
                            </td>
                        </tr>
                        <tr>
                            <td>#ADT-002</td>
                            <td>Sarah Johnson</td>
                            <td>Luna (Persian Cat)</td>
                            <td>2025-11-18</td>
                            <td><span class="status-badge status-approved">Approved</span></td>
                            <td>
                                <a href="#" class="btn-primary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">View</a>
                                <a href="#" class="btn-primary btn-secondary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">Edit</a>
                            </td>
                        </tr>
                        <tr>
                            <td>#ADT-003</td>
                            <td>Mike Davis</td>
                            <td>Buddy (Labrador)</td>
                            <td>2025-11-15</td>
                            <td><span class="status-badge status-completed">Completed</span></td>
                            <td>
                                <a href="#" class="btn-primary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">View</a>
                                <a href="#" class="btn-primary btn-secondary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">Edit</a>
                            </td>
                        </tr>
                        <tr>
                            <td>#ADT-004</td>
                            <td>Emily Wilson</td>
                            <td>Tweety (Parakeet)</td>
                            <td>2025-11-12</td>
                            <td><span class="status-badge status-review">Under Review</span></td>
                            <td>
                                <a href="#" class="btn-primary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">View</a>
                                <a href="#" class="btn-primary btn-secondary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">Edit</a>
                            </td>
                        </tr>
                        <tr>
                            <td>#ADT-005</td>
                            <td>Robert Brown</td>
                            <td>Charlie (Beagle)</td>
                            <td>2025-11-10</td>
                            <td><span class="status-badge status-rejected">Rejected</span></td>
                            <td>
                                <a href="#" class="btn-primary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">View</a>
                                <a href="#" class="btn-primary btn-secondary" style="padding: 8px 16px; font-size: 14px; text-decoration: none;">Edit</a>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            
            <div style="margin-top: 40px;">
                <h3 style="color: #2d3748; margin-bottom: 20px;">Quick Stats</h3>
                <div class="card-grid">
                    <div class="card">
                        <div class="card-image" style="background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);">📈</div>
                        <div class="card-content">
                            <h3>Monthly Adoption Trend</h3>
                            <p>Adoptions have increased by 25% this month compared to last month.</p>
                            <p><strong>Current Month:</strong> 12 adoptions</p>
                            <p><strong>Previous Month:</strong> 9 adoptions</p>
                        </div>
                    </div>
                    
                    <div class="card">
                        <div class="card-image" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">🐕</div>
                        <div class="card-content">
                            <h3>Most Adopted Breeds</h3>
                            <p><strong>1. Labrador:</strong> 15 adoptions</p>
                            <p><strong>2. Golden Retriever:</strong> 12 adoptions</p>
                            <p><strong>3. Persian Cat:</strong> 8 adoptions</p>
                            <p><strong>4. Beagle:</strong> 6 adoptions</p>
                        </div>
                    </div>
                    
                    <div class="card">
                        <div class="card-image" style="background: linear-gradient(135deg, #ed8936 0%, #dd6b20 100%);">⏱️</div>
                        <div class="card-content">
                            <h3>Average Processing Time</h3>
                            <p><strong>Application to Approval:</strong> 3-5 days</p>
                            <p><strong>Approval to Completion:</strong> 1-2 days</p>
                            <p><strong>Total Process:</strong> 4-7 days average</p>
                            <p style="color: #48bb78; font-weight: 600;">✓ Faster than industry average</p>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</body>
</html>