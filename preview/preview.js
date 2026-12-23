// The local syllabus preview: tabs, the switch between the light and the dark theme, and stepping through diagrams.
(function () {
  var root = document.documentElement;
  var button = document.getElementById('theme');
  var steppers = [];
  var active = null;

  // A diagram stands still at frame N when its address ends in #sN.  With #once it plays one time from the start
  // and stands at its last frame; Play shows it that way, and when its time is up the buttons are at the last frame too.
  function Stepper(figure) {
    var self = this;
    this.figure = figure;
    this.img = figure.querySelector('img');
    this.frames = parseInt(figure.dataset.frames, 10) || 1;
    this.seconds = parseFloat(figure.dataset.seconds) || 20;
    this.frame = 0;
    this.playing = false;
    this.timer = null;
    this.prev = figure.querySelector('.prev');
    this.next = figure.querySelector('.next');
    this.play = figure.querySelector('.play');
    this.count = figure.querySelector('.count');
    this.prev.addEventListener('click', function () { self.go(self.frame - 1); });
    this.next.addEventListener('click', function () { self.go(self.frame + 1); });
    this.play.addEventListener('click', function () { if (self.playing) self.go(self.frame); else self.run(); });
    figure.addEventListener('mouseenter', function () { active = self; });
    figure.addEventListener('focus', function () { active = self; });
    figure.addEventListener('click', function () { active = self; });
  }
  Stepper.prototype.run = function () {
    var self = this;
    clearTimeout(this.timer);
    this.playing = true;
    // Another picture first, so that the animation starts from its beginning whatever was shown before.
    this.img.setAttribute('src', '');
    this.show();
    this.timer = setTimeout(function () { self.go(self.frames - 1); }, this.seconds * 1000);
  };
  Stepper.prototype.go = function (frame) {
    clearTimeout(this.timer);
    this.timer = null;
    this.playing = false;
    this.frame = Math.max(0, Math.min(this.frames - 1, frame));
    this.show();
  };
  Stepper.prototype.show = function () {
    var theme = root.dataset.theme === 'dark' ? 'dark' : 'light';
    var src = this.figure.dataset.base + '-' + theme + '.svg' + (this.playing ? '#once' : '#s' + this.frame);
    if (this.img.getAttribute('src') !== src) this.img.setAttribute('src', src);
    this.count.textContent = this.playing ? 'playing' : (this.frame + 1) + ' / ' + this.frames;
    this.play.textContent = this.playing ? 'Stop' : 'Play';
    this.prev.disabled = !this.playing && this.frame === 0;
    this.next.disabled = !this.playing && this.frame === this.frames - 1;
  };

  function apply(theme) {
    root.dataset.theme = theme;
    if (button) button.textContent = theme === 'dark' ? 'Light theme' : 'Dark theme';
    steppers.forEach(function (stepper) { if (stepper.playing) stepper.run(); else stepper.show(); });
  }

  document.querySelectorAll('figure.stepper').forEach(function (figure) { steppers.push(new Stepper(figure)); });
  apply(root.dataset.theme === 'dark' ? 'dark' : 'light');
  if (button) {
    button.addEventListener('click', function () {
      var next = root.dataset.theme === 'dark' ? 'light' : 'dark';
      try { localStorage.setItem('theme', next); } catch (e) {}
      apply(next);
    });
  }

  // The arrow keys step the diagram that the pointer is on, or that has the focus.
  document.addEventListener('keydown', function (event) {
    if (!active || event.altKey || event.ctrlKey || event.metaKey) return;
    if (event.key === 'ArrowRight') active.go(active.frame + 1);
    else if (event.key === 'ArrowLeft') active.go(active.frame - 1);
    else if (event.key === 'Home') active.go(0);
    else if (event.key === 'End') active.go(active.frames - 1);
    else return;
    event.preventDefault();
  });

  document.querySelectorAll('[data-tabs]').forEach(function (bar) {
    var scope = bar.parentElement;
    bar.querySelectorAll('.tab').forEach(function (tab) {
      tab.addEventListener('click', function () {
        bar.querySelectorAll('.tab').forEach(function (t) { t.classList.toggle('on', t === tab); });
        scope.querySelectorAll('[data-pane]').forEach(function (pane) {
          pane.classList.toggle('on', pane.dataset.pane === tab.dataset.tab);
        });
      });
    });
  });
})();
