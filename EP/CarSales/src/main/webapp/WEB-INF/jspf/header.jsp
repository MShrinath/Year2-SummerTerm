<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Car Sales</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .jumbotron {
            background-image: url('http://localhost:8080/CarSales/images/bg.png'); /* Replace with the path to your image */
            background-size: cover;
            background-position: center;
            color: white; /* Ensure the text is visible against the background */
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5); /* Add some shadow for better readability */
            padding: 2rem 1rem;
        }
        .navbar-light .navbar-brand {
            color: rgba(0,0,0,.9);
        }
        /* Add margin to move the navbar down */
        nav {
            margin-top: 110px; /* Adjust this value to control the distance from the top */
        }
    </style>
</head>
<body>

<div class="jumbotron">
    <h1>Car Sales</h1>
    <p>Buy Cars Here</p>
    <hr>

    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand" href="/CarSales/">Home</a>
        <a class="navbar-brand" href="/CarSales/registration.jsp">Registration</a>
        <a class="navbar-brand" href="/CarSales/login.jsp">Login</a>
        <a class="navbar-brand" href="/CarSales/contactus.jsp">ContactUs</a>
        <a class="navbar-brand" href="/CarSales/brand.jsp">BrandAdd</a>
        <a class="navbar-brand" href="/CarSales/carmodel.jsp">ModelAdd</a>
        <a class="navbar-brand" href="/CarSales/car.jsp">CarAdd</a>
        <a class="navbar-brand" href="/CarSales/carlist.jsp">CarList</a>
        <a class="navbar-brand" href="/CarSales/brandlist.jsp">BrandList</a>
        <a class="navbar-brand" href="/CarSales/carmodellist.jsp">ModelList</a>
    </nav>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
