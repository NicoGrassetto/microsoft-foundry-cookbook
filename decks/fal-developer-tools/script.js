const slides = Array.from(document.querySelectorAll(".slide"));
const controls = document.querySelector(".controls");
const previous = document.querySelector("#previous");
const next = document.querySelector("#next");
const counter = document.querySelector("#slide-counter");
const progress = document.querySelector("#progress");
const osTabs = Array.from(document.querySelectorAll(".os-tab"));
const cmdPanels = Array.from(document.querySelectorAll(".cmd-panel"));
let current = 0;

function showSlide(index, moveFocus = false) {
  current = Math.max(0, Math.min(index, slides.length - 1));
  const activeElement = document.activeElement;
  const focusWillBeHidden = slides.some(
    (slide, position) => position !== current && slide.contains(activeElement),
  );

  slides.forEach((slide, position) => {
    slide.hidden = position !== current;
  });

  previous.disabled = current === 0;
  next.disabled = current === slides.length - 1;
  counter.textContent = `${String(current + 1).padStart(2, "0")} / ${String(slides.length).padStart(2, "0")}`;
  progress.max = slides.length;
  progress.value = current + 1;

  if (moveFocus || focusWillBeHidden || activeElement?.disabled) {
    const heading = slides[current].querySelector("h1, h2");
    heading.tabIndex = -1;
    heading.focus({ preventScroll: true });
  }

  window.scrollTo(0, 0);
}

function slideFromHash(moveFocus = false) {
  const index = slides.findIndex((slide) => `#${slide.id}` === location.hash);
  showSlide(index === -1 ? 0 : index, moveFocus);
}

function navigate(index, moveFocus = false) {
  const target = Math.max(0, Math.min(index, slides.length - 1));
  if (target !== current) {
    history.pushState(null, "", `#${slides[target].id}`);
    showSlide(target, moveFocus);
  }
}

function selectOs(os) {
  osTabs.forEach((tab) => {
    tab.setAttribute("aria-selected", String(tab.dataset.os === os));
  });
  cmdPanels.forEach((panel) => {
    panel.hidden = panel.id !== `cmd-${os}`;
  });
}

osTabs.forEach((tab) => {
  tab.addEventListener("click", () => selectOs(tab.dataset.os));
});

previous.addEventListener("click", () => navigate(current - 1));
next.addEventListener("click", () => navigate(current + 1));
document.addEventListener("click", (event) => {
  const link = event.target.closest('a[href^="#slide-"]');
  if (!link || event.button !== 0 || event.altKey || event.ctrlKey || event.metaKey || event.shiftKey) {
    return;
  }
  const index = slides.findIndex((slide) => `#${slide.id}` === link.getAttribute("href"));
  if (index !== -1) {
    event.preventDefault();
    navigate(index, true);
  }
});
window.addEventListener("hashchange", () => slideFromHash(true));
window.addEventListener("popstate", () => slideFromHash(true));
document.addEventListener("keydown", (event) => {
  if (
    event.altKey || event.ctrlKey || event.metaKey || event.shiftKey ||
    event.target.closest("input, textarea, select, button, a, [contenteditable]")
  ) {
    return;
  }

  const targets = {
    ArrowRight: current + 1,
    ArrowDown: current + 1,
    ArrowLeft: current - 1,
    ArrowUp: current - 1,
    Home: 0,
    End: slides.length - 1,
  };

  if (Object.hasOwn(targets, event.key)) {
    event.preventDefault();
    navigate(targets[event.key]);
  }
});

document.body.classList.add("presenting");
controls.hidden = false;
selectOs("macos");
slideFromHash();
