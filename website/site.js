(() => {
  'use strict';
  const $ = (selector, root = document) => root.querySelector(selector);
  const all = (selector, root = document) => [...root.querySelectorAll(selector)];
  const motion = matchMedia('(prefers-reduced-motion: reduce)');
  const demo = window.matrixDemo;
  const body = document.body;
  let paused = motion.matches;
  let toastTimer;
  function toast(message) {
    const el = $('#toast');
    el.textContent = message;
    el.classList.add('visible');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => el.classList.remove('visible'), 2100);
  }
  function tool(el, text, icon) {
    el.title = text;
    el.setAttribute('aria-label', text);
    $('use',el).setAttribute('href', '#i-' + icon);
  }

  // Local navigation
  const nav = $('#nav'), toggle = $('.nav-menu');
  function openNav(state) {
    nav.classList.toggle('open',state);
    toggle.setAttribute('aria-expanded', String(state));
    tool(toggle, state ? 'Close navigation' : 'Open navigation', state ? 'close' : 'menu');
  }
  toggle.addEventListener('click', () => openNav(!nav.classList.contains('open')));
  document.addEventListener('click', e => {
    if (!toggle.contains(e.target) && nav.classList.contains('open')) openNav(false);
  });
  document.addEventListener('focusin', e => {
    if (!e.target.closest('.site-header') && nav.classList.contains('open')) openNav(false);
  });
  matchMedia('(min-width:981px)').addEventListener('change', () => openNav(false));
  const observer = new IntersectionObserver(entries => {
    entries.forEach(({target, isIntersecting}) => {
      const link = $('a[href="#' + target.id + '"]', nav);
      if (isIntersecting) link.setAttribute('aria-current','location');
      else link.removeAttribute('aria-current');
    });
  }, {rootMargin:'-20% 0px -65%'});
  all('a[href^="#"]',nav).forEach(a => observer.observe($(a.hash)));
  const reveal = new IntersectionObserver(entries => {
    for (const {target, isIntersecting} of entries) if (isIntersecting) {
      target.classList.remove('pending');
      reveal.unobserve(target);
    }
  },{rootMargin:'80px 0px'});
  all('.reveal').forEach(el => {
    if (!motion.matches && el.getBoundingClientRect().top > innerHeight + 30) {
      el.classList.add('pending');
      reveal.observe(el);
    }
  });

  // The four rain layers use local glyph strips and compositor transforms.
  const rain = $('.rain-field');
  new IntersectionObserver(([entry]) => {
    rain.classList.toggle('still', !entry.isIntersecting);
  }).observe(rain);

  // Keep the terminal responsive when software compositing is expensive.
  // Only decorative motion is shed. The terminal keeps its own controls.
  let start, samples = 0;
  function checkMotion(now) {
    if (paused || document.hidden || rain.classList.contains('still')) return;
    if (start === undefined) start = now;
    samples++;
    if (now-start < 1050) requestAnimationFrame(checkMotion);
    else if ((samples - 1)*1000 < 24*(now-start)) rain.classList.add('lightweight');
  }
  if (!paused) requestAnimationFrame(checkMotion);

  // The page toolbar stays separate from the simulated Irssi controls.
  function pause(value) {
    paused = value;
    body.classList.toggle('paused',paused);
    tool($('#pause'),paused?'Resume motion and traffic':'Pause motion and traffic',paused?'play':'pause');
    $('#status-label').textContent = paused?'Paused':'Live demo';
    demo?.pause(paused);
  }
  pause(paused);
  motion.addEventListener('change', e => pause(e.matches));
  $('#pause').addEventListener('click', () => pause(!paused));
  $('#reset').addEventListener('click', () => {
    demo?.reset();
    pause(paused);
    toast('Demo reset');
  });
  function expand(state) {
    const panel = $('#demo'), btn = $('#expand');
    if(state) panel.style.minHeight = panel.offsetHeight + 'px';
    body.classList.toggle('expanded',state);
    btn.setAttribute('aria-expanded',String(state));
    tool(btn,state?'Close expanded demo':'Expand demo',state?'close':'expand');
    if(!state) panel.style.minHeight = '';
    all('body > header, body > footer, main > section, .intro, .skip').forEach(el=>{el.inert = state});
    btn.focus({preventScroll:true});
  }
  $('#expand').addEventListener('click', () => expand(!body.classList.contains('expanded')));
  document.addEventListener('keydown', e => {
    if(e.key !== 'Escape') return;
    if(nav.classList.contains('open')) {openNav(false);toggle.focus()}
    else if(body.classList.contains('expanded')) expand(false);
  });
  all('[data-show]').forEach(button => button.addEventListener('click', () => {
    demo?.show(button.dataset.show);
    $('#demo').focus({preventScroll:true});
    $('#demo').scrollIntoView({block:'center'});
  }));
  const video = $('#video');
  $('#watch').addEventListener('click',() => {
    video.play().catch(() => toast('Use the player controls to start the film.'));
  });
  const chapters = all('.chapters button');
  const mediaMessage = $('#media-error');
  let current = null;
  function chapterTime() {
    const next = chapters.filter(b => Number(b.dataset.at) <= video.currentTime + 0.05).pop();
    if (next === current) return;
    current?.removeAttribute('aria-current');
    next?.setAttribute('aria-current','time');
    current = next;
  }
  for(const button of chapters) button.addEventListener('click',() => {
    video.currentTime = Number(button.dataset.at);
    video.play().catch(() => toast('Start playback in the player.'));
    const rect = video.getBoundingClientRect();
    if (rect.top < 75 || rect.bottom > innerHeight) video.scrollIntoView({block:'center'});
  });
  video.addEventListener('timeupdate',chapterTime);
  video.addEventListener('seeked',chapterTime);
  video.addEventListener('error', () => {mediaMessage.hidden = false});
  video.addEventListener('playing', () => {mediaMessage.hidden = true});
  document.addEventListener('visibilitychange', () => {
    if(document.hidden && !video.paused && document.pictureInPictureElement !== video) video.pause();
  });

  // Copy the literal command only. The local-file fallback also works on plain HTTP.
  async function copy(el,btn) {
    let ok = false;
    try {
      await navigator.clipboard.writeText(el.textContent);
      ok = true;
    } catch {
      const sel = getSelection(), range = document.createRange();
      sel.removeAllRanges(); range.selectNodeContents(el); sel.addRange(range);
      try {ok = document.execCommand('copy')} catch {}
      if(ok) sel.removeAllRanges();
    }
    if(!ok) return toast('Text selected. Use your device’s Copy command.');
    const use = $('use',btn);
    btn.classList.add('done');use.setAttribute('href','#i-check');
    clearTimeout(btn.copyTimer);
    btn.copyTimer = setTimeout(() => {
      btn.classList.remove('done');use.setAttribute('href','#i-copy');
    },1800);
    toast('Copied to clipboard');
  }
  function addCopy(el) {
    const btn = document.createElement('button');
    btn.className = 'tool';
    btn.innerHTML = '<svg class="icon"><use href="#i-copy"/></svg>';
    const code = $('code',el);
    tool(btn, 'Copy ' + code.textContent, 'copy');
    btn.addEventListener('click', () => copy(code,btn));
    el.append(btn);
  }
  all('.snippet').forEach(addCopy);
})();
