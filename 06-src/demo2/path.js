// Learning Path scroll experience — reveal, active-step, and path-line drawing.
// Content lives in the HTML; this script only toggles classes (transform/opacity animations).
(function () {
  var section = document.querySelector('.path-section');
  var path = document.querySelector('.path');
  if (!section || !path || !('IntersectionObserver' in window)) return;

  // Static list fallback: leave everything visible and expanded.
  if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;

  section.classList.add('js-anim');

  var steps = Array.prototype.slice.call(path.querySelectorAll('.path-step'));

  // Reveal steps as they enter the viewport (works in both scroll directions).
  var reveal = new IntersectionObserver(function (entries) {
    entries.forEach(function (e) {
      e.target.classList.toggle('in-view', e.isIntersecting);
    });
  }, { threshold: 0.3 });
  steps.forEach(function (s) { reveal.observe(s); });

  // Active step = the one crossing the middle band of the viewport.
  var activate = new IntersectionObserver(function (entries) {
    entries.forEach(function (e) {
      if (e.isIntersecting) {
        steps.forEach(function (s) {
          s.classList.toggle('active', s === e.target);
        });
      }
    });
  }, { rootMargin: '-40% 0px -40% 0px' });
  steps.forEach(function (s) { activate.observe(s); });

  // Path line progressively draws to the viewport's midpoint.
  var ticking = false;
  function drawLine() {
    var rect = path.getBoundingClientRect();
    var mid = window.innerHeight * 0.5;
    var p = Math.min(1, Math.max(0, (mid - rect.top) / rect.height));
    path.style.setProperty('--path-progress', p);
    ticking = false;
  }
  window.addEventListener('scroll', function () {
    if (!ticking) {
      ticking = true;
      requestAnimationFrame(drawLine);
    }
  }, { passive: true });
  window.addEventListener('resize', drawLine);
  drawLine();
})();
