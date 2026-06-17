alert("JS WORKS");
document.addEventListener("DOMContentLoaded", () => {

    let form = document.getElementById("form");

    form.addEventListener("submit", async (e) => {

        e.preventDefault();

        let nombre = document.getElementById("nombre").value;
        let password = document.getElementById("password").value;

        let persona = { nombre, password };

        let response = await fetch("../../backend/php/regesta.php", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify(persona)
        });

        let data = await response.json();

        if (data.success === "ok") {
            window.location.href = "../htm/login.html";
        } else {
            alert("error");
        }
    });

});