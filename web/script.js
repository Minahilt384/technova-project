console.log("script.js loaded");

// Extra feature 1: current year in footer
document.getElementById("year").textContent = new Date().getFullYear();

// Extra feature 2: dark mode button
document.getElementById("themeBtn").addEventListener("click", function () {
  document.body.classList.toggle("dark");
});

// Form validation
document.getElementById("contactForm").addEventListener("submit", function (event) {
  event.preventDefault();

  const name = document.getElementById("name").value.trim();
  const email = document.getElementById("email").value.trim();
  const message = document.getElementById("message").value.trim();
  const result = document.getElementById("result");

  if (name === "") {
    result.textContent = "Error: please enter your name.";
    result.className = "error";
  } else if (!email.includes("@") || !email.includes(".")) {
    result.textContent = "Error: email must contain @ and .";
    result.className = "error";
  } else if (message.length < 10) {
    result.textContent = "Error: message must be at least 10 characters.";
    result.className = "error";
  } else {
    result.textContent = "Success! Thank you, " + name + ".";
    result.className = "success";
    this.reset();
  }
});