<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.klu.carsales.db.DB"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Car Model List</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    <style>
        body {
            background: linear-gradient(135deg, #ff758c, #ff7eb3);
            background-size: 200% 200%;
            animation: gradientBG 10s ease infinite;
            color: #fff;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .container {
            padding: 2rem;
            border-radius: 1rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            background: rgba(0, 0, 0, 0.7);
        }

        h2 {
            color: #fff;
            text-align: center;
            margin-bottom: 1rem;
        }

        table {
            background: rgba(255, 255, 255, 0.2);
            border-radius: 0.5rem;
            overflow: hidden;
            margin-top: 1rem;
        }

        thead {
            background: linear-gradient(135deg, #00c6ff, #0072ff);
            color: #fff;
            text-align: center;
        }

        thead th {
            text-transform: uppercase;
            letter-spacing: 0.1rem;
            padding: 0.75rem;
            font-weight: bold;
            border-bottom: 2px solid #fff;
        }

        tbody tr {
            transition: background 0.3s ease;
            text-align: center;
        }

        tbody tr:hover {
            background: rgba(255, 255, 255, 0.1);
        }

        tbody td {
            padding: 0.75rem;
        }

        .btn-success, .btn-warning, .btn-danger {
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
        }

        .btn-success:hover {
            background-color: #28a745;
            box-shadow: 0 4px 10px rgba(40, 167, 69, 0.4);
        }

        .btn-warning:hover {
            background-color: #ffc107;
            box-shadow: 0 4px 10px rgba(255, 193, 7, 0.4);
        }

        .btn-danger:hover {
            background-color: #dc3545;
            box-shadow: 0 4px 10px rgba(220, 53, 69, 0.4);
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
                <h2>Car Model List</h2>
                <hr>

                <table class="table table-striped table-bordered">
                    <thead>
                        <tr>
                            <th scope="col">ID</th>
                            <th scope="col">Model Name</th>
                            <th scope="col">Brand Name</th>
                            <th scope="col">Option</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        Connection con = DB.getCon();
                        String carmodelsql = "select * from model Inner join brand on brand.id = model.brand_id";
                        PreparedStatement carmodelpstmt = con.prepareStatement(carmodelsql);
                        ResultSet carmodelrs = carmodelpstmt.executeQuery();
                        while(carmodelrs.next()){
                        %>
                            <tr>
                                <th><%=carmodelrs.getInt("model.id") %></th>
                                <td><%=carmodelrs.getString("model.name") %></td>
                                <td><%=carmodelrs.getString("brand.name") %></td>
                                <td>
                                    <a href="carmodelshow.jsp?id=<%=carmodelrs.getInt("model.id") %>" class="btn btn-success">Show</a>
                                    <a href="carmodeledit.jsp?id=<%=carmodelrs.getInt("model.id") %>" class="btn btn-warning">Edit</a>
                                    <a href="carmodeldelete.jsp?id=<%=carmodelrs.getInt("model.id") %>" class="btn btn-danger">Delete</a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</body>

</html>
