<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
  <style>
    body {
      background: linear-gradient(135deg, #a2c2e8, #f9c9c0);
      background-size: 200% 200%;
      animation: gradientBG 5s ease infinite;
      color: #333;
    }
    
    @keyframes gradientBG {
      0% { background-position: 0% 50%; }
      100% { background-position: 100% 50%; }
    }

    .search-bar {
      background: rgba(255, 255, 255, 0.9);
      color: #333;
      border-radius: 0.5rem;
      padding: 1rem;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }
    
    .card {
      background: #ffffff;
      border-radius: 0.5rem;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
      transition: transform 0.3s, box-shadow 0.3s;
    }
    
    .card:hover {
      transform: translateY(-5px);
      box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
    }

    .card-body {
      color: #333;
    }

    .btn-primary {
      background: linear-gradient(135deg, #f39c12, #f1c40f);
      border: none;
      transition: background 0.3s;
    }

    .btn-primary:hover {
      background: linear-gradient(135deg, #f1c40f, #f39c12);
    }

    .section-heading {
      margin-bottom: 2rem;
      font-size: 2rem;
      font-weight: bold;
      color: #333;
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
        <div class="search-bar form-inline mb-4" align="right">
          <input type="text" class="form-control mr-2" placeholder="Search">
          <button class="btn btn-info">SEARCH</button>
        </div>
        
        <h2 class="section-heading">Top Company Cars</h2>
        
        <div class="row">
          <div class="col-md-4">
            <div class="card">
              <img src="images/toyoto.jpg" class="card-img-top" alt="Toyota Car" style="height: 150px; width: 100%;">
              <div class="card-body">
                <h5 class="card-title">Toyota Cars</h5>
                <p class="card-text">Mileage : 20km/litre</p>
                <p class="card-text">Manufactured in :Chennai</p>
                <p class="card-text">Rs.5,00,000</p>
                <a href="#" class="btn btn-primary">Go view</a>
              </div>
            </div>
          </div>
          <div class="col-md-4">
            <div class="card">
              <img src="images/suzuki.jpeg" class="card-img-top" alt="Suzuki Car" style="height: 150px; width: 100%;">
              <div class="card-body">
                <h5 class="card-title">Suzuki Cars</h5>
                <p class="card-text">Mileage : 30km/litre</p>
                <p class="card-text">Manufactured in :Kolkata</p>
                <p class="card-text">Rs.15,00,000</p>
                <a href="#" class="btn btn-primary">Go view</a>
              </div>
            </div>
          </div>
          <div class="col-md-4">
            <div class="card">
              <img src="images/tata.jpeg" class="card-img-top" alt="Tata Car" style="height: 150px; width: 100%;">
              <div class="card-body">
                <h5 class="card-title">Tata Cars</h5>
                <p class="card-text">Mileage :25km/litre</p>
                <p class="card-text">Manufactured in :Hyderabad</p>
                <p class="card-text">Rs.10,00,000</p>
                <a href="#" class="btn btn-primary">Go view</a>
              </div>
            </div>
          </div>
          <br>
          <br>
          <br>
          <br>
          <br>
          <div class="col-md-4">
            <div class="card">
              <img src="images/huyndai.jpg" class="card-img-top" alt="Tata Car" style="height: 150px; width: 100%;">
              <div class="card-body">
                <h5 class="card-title">Hyundai Cars</h5>
                <p class="card-text">Mileage :30km/litre</p>
                <p class="card-text">Manufactured in :Banglore</p>
                <p class="card-text">Rs.20,00,000</p>
                <a href="#" class="btn btn-primary">Go view</a>
              </div>
            </div>
          </div>
          <div class="col-md-4">
            <div class="card">
              <img src="images/wolkswageb.jpg" class="card-img-top" alt="Tata Car" style="height: 150px; width: 100%;">
              <div class="card-body">
                <h5 class="card-title">Wolksvagen Cars</h5>
                <p class="card-text">Mileage :15km/litre</p>
                <p class="card-text">Manufactured in :Mumbai</p>
                <p class="card-text">Rs.15,00,000</p>
                <a href="#" class="btn btn-primary">Go view</a>
              </div>
            </div>
          </div>
          <div class="col-md-4">
            <div class="card">
              <img src="images/renault.jpg" class="card-img-top" alt="Tata Car" style="height: 150px; width: 100%;">
              <div class="card-body">
                <h5 class="card-title">Renault Cars</h5>
                <p class="card-text">Mileage :20km/litre</p>
                <p class="card-text">Manufactured in :New Delhi</p>
                <p class="card-text">Rs.25,00,000</p>
                <a href="#" class="btn btn-primary">Go view</a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</body>
</html>
