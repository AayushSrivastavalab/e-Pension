$(document).ready(function () {
    console.log("Government e-Portal");


    $("#email").blur(function () {
        var email = $(this).val().trim();
        if (!email) {
            alert("Email cannot be blank.");
        } else if (!validateEmail(email)) {
            alert("Please enter a valid email address.");
        }
    });

    $("form[action='login']").on("submit", function (e) {
        const email = $("input[name='email']").val().trim();
        const password = $("input[name='psw']").val().trim();

        if (!email || !validateEmail(email)) {
            alert("Please enter a valid email.");
            e.preventDefault();
        }

        if (!password) {
            alert("Password cannot be blank.");
            e.preventDefault();
        }
    });

    $("form[action='register']").on("submit", function (e) {
        const password = $("input[name='psw']").val().trim();
        const confirmPassword = $("input[name='pswRepeat']").val().trim();
        const passwordPattern = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$/;

        if (!passwordPattern.test(password)) {
            alert("Password must be at least 8 characters long and include:\n- One uppercase letter\n- One lowercase letter\n- One digit\n- One special character.");
            e.preventDefault();
            return;
        }

        if (password !== confirmPassword) {
            alert("Passwords do not match.");
            e.preventDefault();
        }
    });

    // Utility function
    function validateEmail(email) {
        const pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return pattern.test(email);
    }
});
