<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Smart Daily Goal Tracker</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>

body{
background: linear-gradient(
135deg,
#dbeafe,
#eef2ff
);
min-height:100vh;
}

.hero{
margin-top:80px;
text-align:center;
}

.hero h1{
font-size:55px;
font-weight:bold;
}

.hero p{
font-size:22px;
color:#555;
}

.card{
border:none;
border-radius:20px;
box-shadow:0 8px 20px rgba(0,0,0,.08);
transition:.3s;
}

.card:hover{
transform:translateY(-8px);
}

.btn{
border-radius:30px;
padding:12px 28px;
}

.quote-box{
background:white;
padding:20px;
border-radius:20px;
box-shadow:0 5px 15px rgba(0,0,0,.08);
margin-top:40px;
}

</style>

</head>

<body>

<%
Connection con=
DBConnection.getConnection();

Statement st=
con.createStatement();


ResultSet totalRs=
st.executeQuery(
"select count(*) from goals"
);

totalRs.next();

int totalGoals=
totalRs.getInt(1);


ResultSet completedRs=
st.executeQuery(
"select count(*) from goals where status='Completed'"
);

completedRs.next();

int completedGoals=
completedRs.getInt(1);


int progress=0;

if(totalGoals>0){
progress=
(completedGoals*100)/totalGoals;
}
%>


<div class="container">

<div class="hero">

<h1>
Smart Goal Tracker
</h1>

<p>
Track. Complete. Grow.
</p>

<a href="addbutton.jsp"
class="btn btn-primary me-3">
Add Goal
</a>

<a href="viewGoals.jsp"
class="btn btn-success">
View Goals
</a>

</div>



<div class="row mt-5 g-4">

<div class="col-md-4">
<div class="card p-4 text-center">

<h3>Goals Added</h3>

<h2>
<%=totalGoals%>
</h2>

</div>
</div>


<div class="col-md-4">
<div class="card p-4 text-center">

<h3>Completed</h3>

<h2>
<%=completedGoals%>
</h2>

</div>
</div>


<div class="col-md-4">
<div class="card p-4 text-center">

<h3>Progress</h3>

<h2>
<%=progress%>%
</h2>

</div>
</div>

</div>



<div class="quote-box text-center">

<h4>
"Small daily progress
becomes big results."
</h4>

</div>



<div class="mt-5">

<h4 class="mb-3">
Today's Progress
</h4>

<div class="progress"
style="height:30px; border-radius:30px;">

<div
class="progress-bar
progress-bar-striped
progress-bar-animated"

style="width:<%=progress%>%">

<%=progress%>% Complete

</div>

</div>

</div>

</div>

</body>
</html>