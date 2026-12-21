const travelerTrack = document.querySelector('#traveler-slides');
const travelerControls = document.querySelector('.traveler-controls');
const travelerSlides = [...travelerTrack.children];
const travelerPosition = travelerControls.querySelector('.traveler-position');
const travelerReducedMotion = matchMedia('(prefers-reduced-motion: reduce)');

const currentTraveler = () => Math.min(travelerSlides.length - 1,
  Math.round(travelerTrack.scrollLeft / (travelerTrack.clientWidth || 1)));

function showTravelerPosition() {
  const current = currentTraveler();
  const lang = document.documentElement.lang;
  const separator = { vi: ' trên ', ja: ' / ', es: ' de ', en: ' of ' }[lang] || ' / ';
  travelerPosition.textContent = (current + 1) + separator + travelerSlides.length;
}

let requestedTraveler = null;
function goToTraveler(index) {
  requestedTraveler = index;
  travelerTrack.scrollTo({
    left: index * travelerTrack.clientWidth,
    behavior: travelerReducedMotion.matches ? 'instant' : 'smooth'
  });
}

for (const control of travelerControls.querySelectorAll('[data-step]')) {
  control.addEventListener('click', () => {
    const start = requestedTraveler ?? currentTraveler();
    goToTraveler((start + Number(control.dataset.step) + travelerSlides.length) % travelerSlides.length);
  });
}

travelerTrack.addEventListener('scroll', () => {
  if (requestedTraveler !== null && Math.abs(travelerTrack.scrollLeft - requestedTraveler * travelerTrack.clientWidth) < 2) requestedTraveler = null;
  showTravelerPosition();
}, { passive: true });
travelerTrack.addEventListener('pointerdown', () => { requestedTraveler = null; });
travelerTrack.addEventListener('keydown', () => { requestedTraveler = null; });
showTravelerPosition();
travelerControls.hidden = false;
