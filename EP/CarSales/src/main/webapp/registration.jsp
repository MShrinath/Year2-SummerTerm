<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    <style>
        body {
            background: linear-gradient(45deg, #ff9a9e, #fad0c4, #fad0c4, #ff9a9e);
            background-size: 400% 400%;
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
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .container {
            background: rgba(0, 0, 0, 0.85);
            padding: 2rem;
            border-radius: 1rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            animation: fadeIn 0.5s ease-in-out;
            color: #fff;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .form-group label {
            font-weight: bold;
            color: #ffb3b3; /* Softer color for labels */
        }

        .btn-primary {
            background-color: #ff6f61;
            border: none;
            transition: background-color 0.3s, box-shadow 0.3s;
            box-shadow: 0 4px 15px rgba(255, 111, 97, 0.4);
        }

        .btn-primary:hover {
            background-color: #de6262;
            box-shadow: 0 6px 20px rgba(222, 98, 98, 0.6);
        }

        .form-control, .form-control:focus {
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

        /* Specific style for the photo upload invalid feedback */
        .photo-upload .invalid-feedback {
            color: blue;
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
                <h2 class="text-center">Registration</h2>
                <hr>

                <form action="reg" method="post" class="needs-validation" novalidate enctype="multipart/form-data">
                    <div class="form-group photo-upload">
                        <label for="exampleInputName">Name</label>
                        <input type="text" class="form-control" name="name" id="exampleInputName" placeholder="Enter Name" required>
                        <div class="invalid-feedback">
                            Please provide a name.
                        </div>
                    </div>

                    <div class="form-group photo-upload">
                        <label for="exampleInputMobile">Mobile</label>
                        <input type="text" class="form-control" name="mobile" id="exampleInputMobile" placeholder="Enter Mobile" pattern="^\d{10}$" required>
                        <div class="invalid-feedback">
                            Please provide a valid 10-digit mobile number.
                        </div>
                    </div>

                    <div class="form-group photo-upload">
                        <label for="exampleInputEmail1">Email address</label>
                        <input type="email" class="form-control" name="email" id="exampleInputEmail1" placeholder="Enter email" required>
                        <div class="invalid-feedback">
                            Please provide a valid email address.
                        </div>
                    </div>

                    <div class="form-group photo-upload">
                        <label for="exampleInputPassword1">Password</label>
                        <input type="password" class="form-control" name="password" id="exampleInputPassword1" placeholder="Password" required minlength="6">
                        <div class="invalid-feedback">
                            Please provide a password that is at least 6 characters long.
                        </div>
                    </div>

                    <div class="form-group photo-upload">
                        <label for="exampleInputPhoto">Photo</label>
                        <input type="file" class="form-control" name="photo" id="exampleInputPhoto" required>
                        <div class="invalid-feedback">
                            Please upload a photo.
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary btn-block">Register</button>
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
    </script>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</body>
</html>
