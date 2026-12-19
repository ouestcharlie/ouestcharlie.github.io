// Screenshot overlay: a click on an image link with class "oec-lightbox"
// (from _includes/post-image.html) shows the full-size image over the page.
// Closes on click anywhere or Escape. Without JavaScript the link opens the image.
document.addEventListener("DOMContentLoaded", function () {
  var dialog = document.createElement("dialog");
  dialog.className = "oec-lightbox-dialog";
  var img = document.createElement("img");
  dialog.appendChild(img);
  document.body.appendChild(dialog);

  dialog.addEventListener("click", function () {
    dialog.close();
  });

  // Capture phase: runs before the theme's own click handler on every link
  // (_layouts/default.html), which would navigate to the image after 300 ms.
  document.addEventListener(
    "click",
    function (event) {
      var link = event.target.closest("a.oec-lightbox");
      if (!link || typeof dialog.showModal !== "function") return;
      event.preventDefault();
      event.stopPropagation();
      img.src = link.href;
      img.alt = (link.querySelector("img") || {}).alt || "";
      dialog.showModal();
    },
    true
  );
});
