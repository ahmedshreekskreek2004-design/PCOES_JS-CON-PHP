let form = document.querySelector("#form");

form.addEventListener("submit", async (e) => {
    e.preventDefault();

    let nombre = document.getElementById("nombre").value;
    let password = document.getElementById("password").value;

    let response = await fetch("../../backend/php/login.php", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({ nombre, password })
    });

    let data = await response.json();

    if (data.success === "ok") {
        location.href = "../htm/menu.html";
    } else {
        alert("error");
    }
});