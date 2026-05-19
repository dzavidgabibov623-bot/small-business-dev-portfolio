const TELEGRAM_USERNAME = "replace_me";

const telegramLinks = document.querySelectorAll("[data-telegram-link]");
const normalizedUsername = TELEGRAM_USERNAME.trim().replace(/^@/, "");
const isPlaceholderUsername = normalizedUsername === "" || normalizedUsername === "replace_me";

telegramLinks.forEach((link) => {
  if (isPlaceholderUsername) {
    link.setAttribute("href", "https://t.me/replace_me");
    link.addEventListener("click", (event) => {
      event.preventDefault();
      window.alert("Замените значение в первой строке script.js на финальное имя пользователя Telegram.");
    });
    return;
  }

  link.setAttribute("href", `https://t.me/${normalizedUsername}`);
});

const footerTelegram = document.querySelector(".footer-contact span");

if (footerTelegram && !isPlaceholderUsername) {
  footerTelegram.textContent = `t.me/${normalizedUsername}`;
}

const year = document.querySelector("#year");

if (year) {
  year.textContent = String(new Date().getFullYear());
}

const revealItems = document.querySelectorAll(".reveal");

if ("IntersectionObserver" in window) {
  const revealObserver = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add("is-visible");
          revealObserver.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.12 }
  );

  revealItems.forEach((item) => revealObserver.observe(item));
} else {
  revealItems.forEach((item) => item.classList.add("is-visible"));
}
