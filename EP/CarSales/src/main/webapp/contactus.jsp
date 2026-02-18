<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us | Car Showroom Management System</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f8f9fa;
        }
        .contact-header {
            padding: 60px 0;
            background: linear-gradient(to right, #007bff, #00bfff);
            color: white;
            text-align: center;
        }
        .contact-header h1 {
            font-size: 3rem;
            margin-bottom: 20px;
            animation: fadeIn 2s ease-in;
        }
        .contact-header p {
            font-size: 1.25rem;
            margin-bottom: 30px;
            animation: fadeIn 3s ease-in;
        }
        .form-control:focus {
            box-shadow: none;
            border-color: #007bff;
        }
        .btn-custom {
            background-color: #007bff;
            color: #fff;
        }
        .btn-custom:hover {
            background-color: #0056b3;
        }
        .contact-info {
            margin-top: 30px;
        }
        .contact-info i {
            font-size: 2rem;
            color: #007bff;
        }
        .contact-info h4 {
            margin-top: 10px;
            font-size: 1.25rem;
        }
        .contact-info p {
            font-size: 1rem;
        }
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
    </style>
</head>

<body>
    <div class="container">
        <div class="contact-header">
            <h1>Contact Us</h1>
            <p>We're here to help you with all your car-related queries and concerns.</p>
        </div>

        <div class="row">
            <div class="col-md-6">
                <form id="contactForm">
                    <div class="form-group">
                        <label for="name">Name</label>
                        <input type="text" class="form-control" id="name" placeholder="Your Name" required>
                    </div>
                    <div class="form-group">
                        <label for="email">Email address</label>
                        <input type="email" class="form-control" id="email" placeholder="Your Email" required>
                    </div>
                    <div class="form-group">
                        <label for="message">Message</label>
                        <textarea class="form-control" id="message" rows="4" placeholder="Your Message" required></textarea>
                    </div>
                    <button type="submit" class="btn btn-custom">Send Message</button>
                </form>
            </div>
            <div class="col-md-6 contact-info">
                <h4><i class="fas fa-map-marker-alt"></i> Our Team</h4>
                <p>2200032546 - Gyanadeep Dodla</p>
                <p>2200032705 - Srija</p>
                <p>2200032708 - Shrinath Munagapati</p>
                <h4><i class="fas fa-phone"></i> Call Us</h4>
                <p>+91 - 93xxxxxx12</p>
                <h4><i class="fas fa-envelope"></i> Email Us</h4>
                <p>students@kluniversity.in</p>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.3.1.min.js" integrity="sha384-ts5wtvEGG3EzOvIBD6IFbzjT6zV2vxT6OT4A4fO4zdBqzE7J1c2bdgVJ9RbIHqId" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.14.7/dist/umd/popper.min.js" integrity="sha384-UOa7ZJee7mshnMJ4v3fYx2Tk0xwE1GOWp4ep2T7G3WkG5Qp1eX8kg88aF4d6X6gK" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.min.js" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous"></script>
    <script>
        document.getElementById('contactForm').addEventListener('submit', function(event) {
            event.preventDefault(); // Prevent the default form submission
            
            const name = document.getElementById('name').value.trim();
            const email = document.getElementById('email').value.trim();
            const message = document.getElementById('message').value.trim();
            
            // Simple validation example
            if (name === '' || email === '' || message === '') {
                alert('Please fill out all fields.');
                return false;
            }
            
            // Basic email format validation
            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                alert('Please enter a valid email address.');
                return false;
            }
            
            // Redirect to thank you page
            window.location.href = 'thankyou.jsp';
            
            // Optionally, you can clear the form fields after redirecting
            // document.getElementById('contactForm').reset();
        });
    </script>
</body>

</html>
