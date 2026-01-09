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
    <title>Events - Pet Adoption Portal</title>
    <style>
        /* COPY ALL CSS FROM SHELTERS PAGE */
        /* Just add: */
        
        .event-date {
            background: #667eea;
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 10px;
        }
        
        .participants {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 15px;
            color: #718096;
            font-size: 14px;
        }
        
        .progress-bar {
            flex-grow: 1;
            height: 8px;
            background: #e2e8f0;
            border-radius: 4px;
            overflow: hidden;
        }
        
        .progress-fill {
            height: 100%;
            background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);
            border-radius: 4px;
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
                <li><a href="events-list.jsp" class="active">Events</a></li>
            </ul>
        </nav>
        
        <main>
            <div class="page-header">
                <h2>Adoption Events & Activities</h2>
                <p class="page-description">Browse upcoming pet adoption events and awareness campaigns</p>
            </div>
            
            <div class="kpi-grid">
                <div class="kpi-card">
                    <h3>Upcoming Events</h3>
                    <div class="value">8</div>
                </div>
                <div class="kpi-card">
                    <h3>This Month</h3>
                    <div class="value">3</div>
                </div>
                <div class="kpi-card">
                    <h3>Total Participants</h3>
                    <div class="value">342</div>
                </div>
                <div class="kpi-card">
                    <h3>Success Rate</h3>
                    <div class="value">92%</div>
                </div>
            </div>
            
            <div class="action-buttons">
                <a href="#" class="btn-primary">+ Create New Event</a>
                <a href="<%= request.getContextPath() %>/DashboardServlet" class="btn-primary btn-outline">Back to Dashboard</a>
            </div>
            
            <div class="card-grid">
                <div class="card">
                    <div class="card-image" style="background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);">📅</div>
                    <div class="card-content">
                        <div class="event-date">Nov 30, 2025 • 10:00 AM</div>
                        <h3>Weekend Adoption Fair</h3>
                        <p><strong>📍 Location:</strong> City Park, Main Pavilion</p>
                        <p><strong>🏠 Organizer:</strong> Happy Paws Shelter</p>
                        <p><strong>🎯 Type:</strong> Adoption Fair</p>
                        <p>Join us for our biggest adoption event! Meet dozens of pets looking for homes.</p>
                        <div class="participants">
                            <span>👥 145/200 registered</span>
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: 72%"></div>
                            </div>
                        </div>
                        <div class="action-buttons" style="margin-top: 20px;">
                            <a href="#" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">View Details</a>
                            <a href="#" class="btn-primary btn-secondary" style="padding: 10px 20px; font-size: 14px;">Register</a>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-image" style="background: linear-gradient(135deg, #ed8936 0%, #dd6b20 100%);">🎉</div>
                    <div class="card-content">
                        <div class="event-date">Dec 5, 2025 • 9:00 AM</div>
                        <h3>Pet Vaccination Drive</h3>
                        <p><strong>📍 Location:</strong> Community Center</p>
                        <p><strong>🏠 Organizer:</strong> City Animal Rescue</p>
                        <p><strong>🎯 Type:</strong> Vaccination Drive</p>
                        <p>Free vaccinations for pets. Spay/neuter awareness session included.</p>
                        <div class="participants">
                            <span>👥 89/150 registered</span>
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: 59%"></div>
                            </div>
                        </div>
                        <div class="action-buttons" style="margin-top: 20px;">
                            <a href="#" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">View Details</a>
                            <a href="#" class="btn-primary btn-secondary" style="padding: 10px 20px; font-size: 14px;">Register</a>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-image" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">🐕</div>
                    <div class="card-content">
                        <div class="event-date">Dec 12, 2025 • 2:00 PM</div>
                        <h3>Dog Training Workshop</h3>
                        <p><strong>📍 Location:</strong> Happy Paws Shelter</p>
                        <p><strong>🏠 Organizer:</strong> Happy Paws Shelter</p>
                        <p><strong>🎯 Type:</strong> Training Workshop</p>
                        <p>Learn basic dog training techniques from certified trainers.</p>
                        <div class="participants">
                            <span>👥 67/80 registered</span>
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: 84%"></div>
                            </div>
                        </div>
                        <div class="action-buttons" style="margin-top: 20px;">
                            <a href="#" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">View Details</a>
                            <a href="#" class="btn-primary btn-secondary" style="padding: 10px 20px; font-size: 14px;">Register</a>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-image" style="background: linear-gradient(135deg, #f56565 0%, #e53e3e 100%);">❤️</div>
                    <div class="card-content">
                        <div class="event-date">Dec 20, 2025 • 6:00 PM</div>
                        <h3>Christmas Fundraiser Gala</h3>
                        <p><strong>📍 Location:</strong> Grand Hotel Ballroom</p>
                        <p><strong>🏠 Organizer:</strong> All Shelters</p>
                        <p><strong>🎯 Type:</strong> Fundraiser</p>
                        <p>Annual fundraiser dinner to support shelter operations.</p>
                        <div class="participants">
                            <span>👥 210/250 registered</span>
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: 84%"></div>
                            </div>
                        </div>
                        <div class="action-buttons" style="margin-top: 20px;">
                            <a href="#" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">View Details</a>
                            <a href="#" class="btn-primary btn-secondary" style="padding: 10px 20px; font-size: 14px;">Donate</a>
                        </div>
                    </div>
                </div>
            </div>
            
            <div style="margin-top: 40px;">
                <h3 style="color: #2d3748; margin-bottom: 20px;">Event Calendar - December 2025</h3>
                <div class="table-placeholder">
                    <table>
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Event Name</th>
                                <th>Type</th>
                                <th>Location</th>
                                <th>Time</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Dec 5</td>
                                <td>Pet Vaccination Drive</td>
                                <td>Vaccination</td>
                                <td>Community Center</td>
                                <td>9:00 AM - 3:00 PM</td>
                                <td><span class="status-badge status-pending">Upcoming</span></td>
                            </tr>
                            <tr>
                                <td>Dec 12</td>
                                <td>Dog Training Workshop</td>
                                <td>Workshop</td>
                                <td>Happy Paws Shelter</td>
                                <td>2:00 PM - 5:00 PM</td>
                                <td><span class="status-badge status-pending">Upcoming</span></td>
                            </tr>
                            <tr>
                                <td>Dec 20</td>
                                <td>Christmas Fundraiser Gala</td>
                                <td>Fundraiser</td>
                                <td>Grand Hotel</td>
                                <td>6:00 PM - 10:00 PM</td>
                                <td><span class="status-badge status-pending">Upcoming</span></td>
                            </tr>
                            <tr>
                                <td>Nov 30</td>
                                <td>Weekend Adoption Fair</td>
                                <td>Adoption Fair</td>
                                <td>City Park</td>
                                <td>10:00 AM - 4:00 PM</td>
                                <td><span class="status-badge status-approved">Active</span></td>
                            </tr>
                            <tr>
                                <td>Nov 15</td>
                                <td>Kitten Adoption Day</td>
                                <td>Adoption Fair</td>
                                <td>Second Chance Shelter</td>
                                <td>11:00 AM - 3:00 PM</td>
                                <td><span class="status-badge status-completed">Completed</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <div class="chart-placeholder" style="margin-top: 40px;">
                <h3>📅 Monthly Events Calendar</h3>
                <p>Interactive calendar showing all scheduled events for December 2025</p>
            </div>
        </main>
    </div>
</body>
</html>