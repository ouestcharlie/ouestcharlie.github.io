// Screenshot overlay: a click on an image link with class "oec-lightbox"
// (from _includes/post-image.html) shows the full-size image over the page.
// Closes on click anywhere, the close button or Escape. Without JavaScript
// the link opens the image.
document.addEventListener("DOMContentLoaded", function () {
  var dialog = document.createElement("dialog");
  dialog.className = "oec-lightbox-dialog";
  var closeButton = document.createElement("button");
  closeButton.type = "button";
  closeButton.className = "oec-lightbox-close";
  closeButton.setAttribute("aria-label", "Close");
  closeButton.textContent = "×";
  var img = document.createElement("img");
  dialog.appendChild(closeButton);
  dialog.appendChild(img);
  document.body.appendChild(dialog);

  var openerLink = null;

  // Any click inside the open dialog, close button included, closes it.
  dialog.addEventListener("click", function () {
    dialog.close();
  });

  dialog.addEventListener("close", function () {
    // Drop the image so the next screenshot doesn't flash the previous one.
    img.removeAttribute("src");
    // Browsers that don't restore focus on close (older Safari).
    if (openerLink) {
      openerLink.focus();
      openerLink = null;
    }
  });

  // Capture phase: runs before the theme's own click handler on every link
  // (the awesome-jekyll-theme default layout), which would navigate to the
  // image after 300 ms.
  document.addEventListener(
    "click",
    function (event) {
      var link = event.target.closest("a.oec-lightbox");
      if (!link) return;
      // Cmd/Ctrl/Shift/Alt-click: let the browser open the image in a new
      // tab or window, but keep the theme from also navigating this tab.
      if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || event.button !== 0) {
        event.stopPropagation();
        return;
      }
      if (typeof dialog.showModal !== "function") return;
      event.preventDefault();
      event.stopPropagation();
      var alt = (link.querySelector("img") || {}).alt || "";
      img.alt = alt;
      dialog.setAttribute("aria-label", alt || "Screenshot");
      img.src = link.href;
      openerLink = link;
      dialog.showModal();
      closeButton.focus();
    },
    true
  );
});
