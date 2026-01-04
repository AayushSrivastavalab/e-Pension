$(document).ready(function () {
    $("form[action='register']").on("submit", function (e) {
        const password = $("input[name='pswd']").val().trim();
        const confirmPassword = $("input[name='pswRepeat']").val().trim();
        const passwordPattern = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/;

        console.log("Password:", `"${password}"`); // for debugging

        if (!passwordPattern.test(password)) {
            alert("Password must be at least 8 characters long and include:\n- One uppercase letter\n- One lowercase letter\n- One number\n- One special character.");
            e.preventDefault();
            return;
        }

        if (password !== confirmPassword) {
            alert("Passwords do not match.");
            e.preventDefault();
        }
    });
});
