var registerForm = document.querySelector("form");

if (registerForm) {
    registerForm.onsubmit = function(e) {
        e.preventDefault();
        var username = document.getElementById("username").value;
        var password = document.getElementById("password").value;

        if (username === "" || password === "") {
            alert("Please complete all fields.");
            return;
        }

        if (password.length < 6) {
            alert("Password must be at least 6 characters long.");
            return;
        }

        alert("Registration successful for " + username + "!");
        registerForm.reset();
    };
}
