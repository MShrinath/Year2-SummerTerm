<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    <style>
        body {
            background: linear-gradient(120deg, #84fab0 0%, #8fd3f4 100%);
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
            0% {
                background-position: 0% 50%;
            }

            50% {
                background-position: 100% 50%;
            }

            100% {
                background-position: 0% 50%;
            }
        }

        .container {
            background: rgba(0, 0, 0, 0.75);
            padding: 2rem;
            border-radius: 1rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            animation: fadeIn 0.5s ease-in-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
            }

            to {
                opacity: 1;
            }
        }

        .form-group label {
            font-weight: bold;
            color: #fff;
        }

        .btn-primary {
            background-color: #8fd3f4;
            border: none;
            transition: background-color 0.3s, box-shadow 0.3s;
            box-shadow: 0 4px 15px rgba(143, 211, 244, 0.4);
        }

        .btn-primary:hover {
            background-color: #84fab0;
            box-shadow: 0 6px 20px rgba(132, 250, 176, 0.6);
        }

        .form-control,
        .form-control:focus {
            background-color: #444;
            color: #fff;
            border-color: #555;
        }

        .form-control::placeholder {
            color: #ccc;
        }

        .invalid-feedback {
            color: #dc3545;
        }

        .was-validated .form-control:valid {
            border-color: #28a745;
        }

        .was-validated .form-control:invalid {
            border-color: #dc3545;
        }

        h2 {
            color: #fff;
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
                <h2 class="text-center">Login</h2>
                <hr>

                <form action="login.jsp" method="post" class="needs-validation" novalidate onsubmit="return handleSubmit(event)">
                    <div class="form-group">
                        <label for="exampleInputEmail1">Email address</label>
                        <input type="email" class="form-control" id="exampleInputEmail1" name="email" placeholder="Enter email" required>
                        <div class="invalid-feedback">
                            Please provide a valid email address.
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="exampleInputPassword1">Password</label>
                        <input type="password" class="form-control" id="exampleInputPassword1" name="password" placeholder="Password" required minlength="6">
                        <div class="invalid-feedback">
                            Please provide a password that is at least 6 characters long.
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary btn-block">Login</button>
                </form>
            </div>
        </div>
    </div>

    <script>
        (function() {
            'use strict';
            window.addEventListener('load', function() {
                var forms = document.getElementsByClassName('needs-validation');
                Array.prototype.filter.call(forms, function(form) {
                    form.addEventListener('submit', function(event) {
                        if (form.checkValidity() === false) {
                            event.preventDefault();
                            event.stopPropagation();
                        }
                        form.classList.add('was-validated');
                    }, false);
                });
            }, false);
        })();

        function handleSubmit(event) {
            event.preventDefault();
            var form = event.target;
            if (form.checkValidity()) {
                alert("Login Success!");
                form.submit();
            }
        }
    </script>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</body>

</html>
