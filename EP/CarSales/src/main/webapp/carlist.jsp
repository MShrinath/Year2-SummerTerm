<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.klu.carsales.db.DB"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Car List</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    <style>
        body {
            background: linear-gradient(135deg, #00c6ff, #0072ff);
            background-size: 200% 200%;
            animation: gradientBG 1s ease infinite;
            color: #fff;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            100% { background-position: 100% 50%; }
        }

        .container {
            padding: 2rem;
            border-radius: 1rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            background: rgba(0, 0, 0, 0.85);
        }

        .card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            background-color: #fff;
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
        }

        .card-body {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 0.5rem;
            padding: 1.5rem;
            color: #000; /* Change text color inside card to black */
        }

        .card-title, .card-text {
            color: #000; /* Change card title and text color to black */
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

        h2 {
            color: #fff; /* Change Car List header color to white */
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
                <h2 class="text-center">Car List</h2>
                <hr>
                <%
                    Connection con = DB.getCon();
                    String carsql = "select * from car Inner join model on model.id = car.model_id";
                    PreparedStatement carpstmt = con.prepareStatement(carsql);
                    ResultSet carrs = carpstmt.executeQuery();
                %>

                <div class="row">
                    <% while(carrs.next()){ %>
                        <div class="col-md-4 mb-4">
                            <div class="card">
                                <div class="card-body">
                                    <h5 class="card-title"><%=carrs.getString("car.title") %></h5>
                                    <p class="card-text"><%=carrs.getString("model.name") %></p>
                                    <p class="card-text"><%=carrs.getString("car.description") %></p>
                                    <p class="card-text">Year: <%=carrs.getInt("car.year") %></p>
                                    <p class="card-text">Price: Rs.<%=carrs.getInt("car.price") %></p>
                                    <a href="carshow.jsp?id=<%=carrs.getInt("car.id") %>" class="btn btn-success">Show</a>
                                    <a href="carshow.jsp?id=<%=carrs.getInt("car.id") %>" class="btn btn-warning">Edit</a>
                                    <a href="carshow.jsp?id=<%=carrs.getInt("car.id") %>" class="btn btn-danger">Delete</a>
                                </div>
                            </div>
                        </div>
                    <% } %>
                </div>

            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</body>

</html>
