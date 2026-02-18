<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vertical Navbar</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    <style>
        /* Ensure the text color of links in the navbar is white */
        .navbar-light .navbar-nav .nav-link {
            color: white;
        }

        /* Optional: Change text color on hover */
        .navbar-light .navbar-nav .nav-link:hover {
            color: #f8f9fa; /* Light color for better visibility on hover */
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-dark">
    <div class="container">
        <ul class="navbar-nav flex-column">
            <li class="nav-item">
                <a class="nav-link" href="/CarSales/">Home</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="/CarSales/carlist.jsp">Car List</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="/CarSales/registration.jsp">Sign Up</a>
            </li>
        </ul>
    </div>
</nav>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</body>
</html>
