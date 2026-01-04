<!DOCTYPE html>
<html>
<head>
  <script src="${pageContext.request.contextPath}/PENSION/js/jquery-3.7.1.min.js"></script>
  <script src="${pageContext.request.contextPath}/PENSION/js/login.js"></script>
  <script src="${pageContext.request.contextPath}/PENSION/js/password.js"></script>
  <link type="text/css"  rel="stylesheet" href="${pageContext.request.contextPath}/PENSION/CSS/base.css"/>
</head>
<body>
<form action="register" method="post">
  <h2> Create Your Account</h2>
  <p>Please fill in the details below to get started</p>

  <label for="fullname">Full Name</label>
  <input type="text" name="fullname" placeholder="Full Name" required>

  <label for="dob">Date of Birth</label>
  <input type="date" name="dob" required>

  <label for="phone">Phone Number</label>
  <input type="text" name="phone" placeholder="Number" required>

  <label for="email">Email</label>
  <input type="text" name="email" placeholder="example@mail.com" required>

  <label for="address">Address</label>
  <textarea name="address" rows="2" placeholder="Your full address" required></textarea>

  <label for="psw">Password</label>
  <input type="password" name="psw" placeholder="Enter Password" required>

  <label for="psw-repeat">Repeat Password</label>
  <input type="password" name="pswRepeat" placeholder="Repeat Password" required>

  <div class="button-group">
    <button type="submit" class="signupbtn">Submit</button>
    <button type="button" class="cancelbtn" onclick="history.back()">Cancel</button>
  </div>
</form>
<script>
  document.querySelector("form").addEventListener("submit", function(e)
  {
  const password = document.querySelector("input[name='psw']").value;
  const confirmPassword = document.querySelector("input[name='pswRepeat']").value;

  if (password !== confirmPassword) {
    alert("password do not match. Please try again later.");
    e.preventDefault();
  }
  });
</script>

</body>
</html>
