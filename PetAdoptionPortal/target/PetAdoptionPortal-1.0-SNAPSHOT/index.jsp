<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Pet Adoption Portal</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .container {
            background: white;
            padding: 50px;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            text-align: center;
            max-width: 600px;
        }
        
        .emoji {
            font-size: 100px;
            margin-bottom: 20px;
        }
        
        h1 {
            color: #2d3748;
            margin-bottom: 15px;
            font-size: 36px;
        }
        
        p {
            color: #718096;
            font-size: 18px;
            margin-bottom: 30px;
        }
        
        .status-box {
            background: #c6f6d5;
            color: #22543d;
            padding: 20px;
            border-radius: 10px;
            margin: 25px 0;
        }
        
        .btn {
            display: inline-block;
            padding: 15px 35px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 18px;
            margin: 10px;
            transition: all 0.3s;
        }
        
        .btn:hover {
            background: #5568d3;
            transform: translateY(-3px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }
        
        .btn-secondary {
            background: #48bb78;
        }
        
        .btn-secondary:hover {
            background: #38a169;
        }
        
        .db-test {
            margin-top: 30px;
            padding: 20px;
            background: #f7fafc;
            border-radius: 10px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="emoji">🐾</div>
        <h1>Pet Adoption & Rescue Portal</h1>
        <p>Connect loving homes with pets in need. Save a life, adopt today!</p>
        
        <div class="status-box">
            <strong>✅ Application Running Successfully!</strong><br>
            Server Time: <%= new java.util.Date() %>
        </div>
        
        <div>
            <a href="<%= request.getContextPath() %>/LoginServlet" class="btn">Login</a>
            <a href="<%= request.getContextPath() %>/RegisterServlet" class="btn btn-secondary">Register</a>
        </div>
        
        <div class="db-test">
            <strong>Database Connection Test:</strong><br><br>
            <% 
                try {
                    java.sql.Connection conn = model.DBConnection.getConnection();
                    if (conn != null) {
                        out.println("<span style='color: #22543d; font-weight: bold;'>✅ Database Connected!</span>");
                        conn.close();
                    } else {
                        out.println("<span style='color: #c53030; font-weight: bold;'>❌ Database Connection Failed</span>");
                    }
                } catch (Exception e) {
                    out.println("<span style='color: #c53030; font-weight: bold;'>❌ Error: " + e.getMessage() + "</span>");
                }
            %>
        </div>
    </div>
</body>
</html>