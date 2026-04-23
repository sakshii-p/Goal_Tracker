<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Goals Dashboard</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>

body{
background:linear-gradient(
135deg,
#dbeafe,
#eef2ff
);
padding-top:50px;
}

.table-box{
background:white;
padding:35px;
border-radius:25px;
box-shadow:0 8px 25px rgba(0,0,0,.1);
}

.btn{
border-radius:25px;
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



ResultSet rs=
st.executeQuery(
"select * from goals"
);
%>


<div class="container">

<h1 class="text-center mb-4">
Smart Goal Dashboard
</h1>


<div class="row mb-4">

<div class="col-md-4">
<div class="card p-3 shadow text-center">

<h4>Total Goals</h4>

<h2>
<%=totalGoals%>
</h2>

</div>
</div>


<div class="col-md-4">
<div class="card p-3 shadow text-center">

<h4>Completed</h4>

<h2>
<%=completedGoals%>
</h2>

</div>
</div>


<div class="col-md-4">
<div class="card p-3 shadow text-center">

<h4>Progress</h4>

<h2>
<%=progress%>%
</h2>

</div>
</div>

</div>



<h4 class="mb-3">
Progress Tracker
</h4>

<div class="progress mb-4"
style="height:30px">

<div
class="progress-bar
progress-bar-striped
progress-bar-animated"

style="width:<%=progress%>%">

<%=progress%>%

</div>

</div>



<div class="table-box">

<table
class="table table-striped
table-hover">

<tr>
<th>ID</th>
<th>Goal</th>
<th>Category</th>
<th>Status</th>
<th>Complete</th>
<th>Delete</th>
</tr>


<%
while(rs.next()){
%>

<tr>

<td>
<%=rs.getInt("id")%>
</td>

<td>
<%=rs.getString("title")%>
</td>

<td>
<%=rs.getString("category")%>
</td>


<td>

<%
String status=
rs.getString("status");

if(status.equals("Completed")){
%>

<span class="badge bg-success">
Completed
</span>

<%
}else{
%>

<span class="badge bg-warning text-dark">
Pending
</span>

<%
}
%>

</td>


<td>

<a
href="completeGoal?id=<%=rs.getInt("id")%>"
class="btn btn-success btn-sm">

Complete

</a>

</td>


<td>

<a
href="deleteGoal?id=<%=rs.getInt("id")%>"
class="btn btn-danger btn-sm">

Delete

</a>

</td>

</tr>

<%
}
%>

</table>


<a
href="index.jsp"
class="btn btn-secondary">

Back Home

</a>

</div>

</div>

</body>
</html>