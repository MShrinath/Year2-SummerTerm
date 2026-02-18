<%@ page import="java.io.*, java.util.*"%>
<html>
<head>
<title>32708Shrinath</title>
</head>
<body>
	<h2>Interest Calculator</h2>
	<hr />
	<form method="post" action="index.jsp">
		Principle (P): <input type="text" name="principal" required>
		Time (T): <input type="text" name="time" required>
		Interest Rate (R): <input type="text" name="rate" required>
		
		<br/>
		<input type="submit" name="action" value="Calculate Simple Interest">
		<br/>
		<input type="submit" name="action" value="Calculate Compound Interest">
	</form>

<%
String Pstr = request.getParameter("principal");
String Tstr = request.getParameter("time");
String Rstr = request.getParameter("rate");
String action = request.getParameter("action");

if (Pstr != null && Tstr != null && Rstr != null) {
	double P = Double.parseDouble(Pstr);
	double T = Double.parseDouble(Tstr);
	double R = Double.parseDouble(Rstr);

	double SI = (P * T * R) / 100;
	double CI = P *((R+1)*(T-1));	


	out.println("<h3>Results:</h3>");
	if ("Calculate Simple Interest".equals(action)) {
	out.println("Simple Interest:" + SI + "<br>");}
	else if ("Calculate Compound Interest".equals(action) ){
	out.println("Compound Interest: " + CI + "<br>");}
}
%>
</body>
</html>




