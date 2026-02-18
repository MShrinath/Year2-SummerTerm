<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.klu.carsales.db.DB"%>
<%@page import="java.sql.Connection"%>

<% Connection con = DB.getCon(); %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Car Add</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    <style>
        body {
            background: linear-gradient(45deg, #ff9a9e, #fad0c4, #fad0c4, #fbc2eb, #a1c4fd, #c2e9fb);
            background-size: 400% 400%;
            animation: gradientBG 2s ease infinite;
            color: white;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .container {
            background: rgba(0, 0, 0, 0.6);
            padding: 2rem;
            border-radius: 0.5rem;
            margin-top: 2rem;
        }

        .form-group label {
            font-weight: bold;
        }

        .btn-custom {
            background-color: #007bff;
            color: #fff;
            box-shadow: 0 0 20px #007bff;
        }

        .btn-custom:hover {
            background-color: #0056b3;
            box-shadow: 0 0 30px #0056b3;
        }

        .form-control, .form-control:focus {
            background-color: #f8f9fa;
            color: #495057;
            border-color: #ced4da;
        }

        .form-control::placeholder {
            color: #6c757d;
        }

        .dropdown-menu {
            background-color: #343a40;
        }

        .dropdown-item {
            color: #fff;
        }

        .dropdown-item:hover {
            background-color: #495057;
        }
    </style>
</head>
<body>
    <div class="container">
        <%@include file="WEB-INF/jspf/header.jsp" %>
        
        <div class="row">
            <div class="col-md-3">
                <%@include file="WEB-INF/jspf/slidebar.jsp" %>
            </div>
            
            <div class="col-md-9">
                <h2 class="mb-4">Add New Car</h2>
                <hr class="my-4">
                
                <form action="caradd" method="post">
                    <div class="form-group">
                        <label for="title">Title</label>
                        <input type="text" class="form-control" id="title" name="title" placeholder="Enter Car Title" required>
                    </div>    
                    
                    <div class="form-group">
                        <label for="description">Description</label>
                        <input type="text" class="form-control" id="description" name="description" placeholder="Enter Car Description" required>
                    </div>    
                    
                    <div class="form-group">
                        <label for="year">Year</label>
                        <input type="number" class="form-control" id="year" name="year" placeholder="Enter Year" required>
                    </div>                
                    
                    <div class="form-group">
                        <label for="price">Price</label>
                        <input type="number" step="0.01" class="form-control" id="price" name="price" placeholder="Enter Price" required>
                    </div>                
                    
                    <div class="form-group">
                        <label for="model_id">Model</label>
                        <select id="model_id" name="model_id" class="form-control" required>
                            <% 
                            String modelsql = "SELECT * FROM model";
                            PreparedStatement modelpstmt = con.prepareStatement(modelsql);
                            ResultSet modelrs = modelpstmt.executeQuery();
                            
                            while(modelrs.next()){
                            %>
                                <option value="<%=modelrs.getInt("id") %>"><%=modelrs.getString("name") %></option>
                            <% } %>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="member_id">Member</label>
                        <select id="member_id" name="member_id" class="form-control" required>
                            <% 
                            String membersql = "SELECT * FROM member";
                            PreparedStatement memberpstmt = con.prepareStatement(membersql);
                            ResultSet memberrs = memberpstmt.executeQuery();
                            
                            while(memberrs.next()){
                            %>
                                <option value="<%=memberrs.getInt("id") %>"><%=memberrs.getString("name") %></option>
                            <% } %>
                        </select>
                    </div>

                    <button type="submit" class="btn btn-custom">Save</button>
                </form>
                
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK3j6qF7pSpLljq2WfiS0n5/P35uXyP4yLZXhFe60PbK2tL" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.14.7/dist/umd/popper.min.js" integrity="sha384-UOa7ZJee7mshnMJ4v3fYx2Tk0xwE1GOWp4ep2T7G3WkG5Qp1eX8kg88aF4d6X6gK" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.min.js" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous"></script>
</body>
</html>
