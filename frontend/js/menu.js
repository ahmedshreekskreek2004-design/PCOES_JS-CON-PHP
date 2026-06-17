document.getElementById("category").addEventListener("change", selectar);

// ======================
// تحميل القائمة (الدروس + الاختبارات)
// ======================
async function selectar() {

    let category = document.getElementById("category").value;

    let response = await fetch("../../backend/php/menu.php", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({ category })
    });

    let data = await response.json();

    let container = document.getElementById("menu");
    container.innerHTML = "";

    data.forEach(element => {

        let btn = document.createElement("button");

        btn.classList.add("leccion");
        btn.innerText = element.title;

        btn.onclick = () => abrirLeccion(element.id, element.category);

        container.appendChild(btn);
    });
}

// ======================
// فتح درس أو اختبار
// ======================
async function abrirLeccion(id, category) {

    let response = await fetch("../../backend/php/leccion.php", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({ id, category })
    });

    let data = await response.json();

    let viewer = document.getElementById("leccion_quiere");

    if (data.type === "leccion") {

        viewer.innerHTML = data.content;

    } else {

        obtenerTest(data.id);
    }
}

// ======================
// تحميل الاختبار
// ======================
async function obtenerTest(id) {

    let response = await fetch("../../backend/php/test.php", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({ id })
    });

    let data = await response.json();

    window.testData = data;

    let html = "";

    data.forEach((q, index) => {

        html += `
            <div>
                <h3>${q.pregunta}</h3>

                <label>
                    <input type="radio" name="q${index}" value="a">
                    ${q.a}
                </label><br>

                <label>
                    <input type="radio" name="q${index}" value="b">
                    ${q.b}
                </label><br>

                <label>
                    <input type="radio" name="q${index}" value="c">
                    ${q.c}
                </label><br><br>
            </div>
        `;
    });

    html += `<button onclick="corregirTest()">Enviar Test</button>`;

    document.getElementById("leccion_quiere").innerHTML = html;
}

// ======================
// تصحيح الاختبار
// ======================
function corregirTest() {

    let score = 0;

    window.testData.forEach((q, index) => {

        let selected = document.querySelector(`input[name="q${index}"]:checked`);

        if (selected && selected.value === q.correcto) {
            score++;
        }
    });

    // عرض النتيجة فوراً
    document.getElementById("leccion_quiere").innerHTML += `
        <h2>⭐ Tu puntuación: ${score} / ${window.testData.length}</h2>
    `;

    // إرسال النتيجة للـ backend
    guardarEstrellas(score);
}
async function guardarEstrellas(score) {

    let response = await fetch("../../backend/php/addstar.php", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({ score })
    });

    let data = await response.json();

    let viewer = document.getElementById("leccion_quiere");

    if (data.success === "ok") {

        viewer.innerHTML += `
            <p>⭐ Estrellas totales: ${data.estrella}</p>
        `;

    } else {

        viewer.innerHTML += `
            <p>${data.message}</p>
        `;
    }
}