const openBtn = document.querySelector("#openLogin");
const loginDialog = document.querySelector("#loginDialog");

openBtn.addEventListener("click", () => {
    loginDialog.showModal();
} );