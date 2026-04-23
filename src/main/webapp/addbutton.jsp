<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Goal</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>

body{
background:linear-gradient(
135deg,
#dbeafe,
#eef2ff
);
min-height:100vh;
}

.goal-card{
max-width:600px;
margin:80px auto;
background:white;
padding:45px;
border-radius:25px;
box-shadow:0 8px 25px rgba(0,0,0,.1);
}

.btn{
border-radius:30px;
padding:12px 30px;
}

</style>

</head>

<body>

<div class="goal-card">

<h2 class="text-center mb-4">
Add New Goal
</h2>

<form action="addGoal" method="post">

<div class="mb-4">

<label class="form-label">
Goal Title
</label>

<input
type="text"
name="title"
class="form-control"
placeholder="Enter your goal"
required>

</div>


<div class="mb-4">

<label class="form-label">
Category
</label>

<select
name="category"
class="form-control">

<option>Study</option>
<option>Fitness</option>
<option>Personal</option>

</select>

</div>


<div class="text-center">

<button
type="submit"
class="btn btn-primary">

Save Goal

</button>

<a
href="index.jsp"
class="btn btn-secondary ms-2">

Back

</a>

</div>

</form>

</div>

</body>
</html>