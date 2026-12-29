/* JLU Gate · product landing page interactions (vanilla, progressive enhancement) */
(function () {
  'use strict';

  var root = document.documentElement;
  var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var nav = document.getElementById('site-nav');
  var hero = document.querySelector('.hero');
  var chapters = Array.prototype.slice.call(document.querySelectorAll('.chapter'));
  var navSections = Array.prototype.slice.call(document.querySelectorAll('[data-nav]'));

  /* 1 · Scroll reveal ------------------------------------------------------ */
  var revealEls = Array.prototype.slice.call(document.querySelectorAll('[data-reveal]'));
  if (reduceMotion || !('IntersectionObserver' in window)) {
    revealEls.forEach(function (el) { el.classList.add('is-visible'); });
  } else {
    var revealObserver = new IntersectionObserver(function (entries, observer) {
      entries.forEach(function (entry) {
        if (!entry.isIntersecting) return;
        entry.target.classList.add('is-visible');
        observer.unobserve(entry.target);
      });
    }, { rootMargin: '0px 0px -8% 0px', threshold: 0.12 });
    revealEls.forEach(function (el) { revealObserver.observe(el); });
  }

  /* 2 · Damped scroll choreography · nav theme · sticky chapter recede ----- */
  function viewportHeight() { return window.innerHeight || 800; }
  function clamp01(n) { return Math.max(0, Math.min(1, n)); }
  var currentY = window.pageYOffset || 0;
  var targetY = currentY;
  var rafPending = false;

  function updateChoreography(y) {
    if (hero) {
      var heroHeight = hero.offsetHeight || 800;
      hero.style.setProperty('--hero-progress', clamp01(y / (heroHeight * 0.86)).toFixed(4));
    }
    var maxScroll = Math.max(1, root.scrollHeight - viewportHeight());
    root.style.setProperty('--scroll-progress', clamp01(y / maxScroll).toFixed(4));
    if (nav) {
      var mode = 'light';
      var line = nav.offsetHeight + 18;
      navSections.forEach(function (section) {
        var r = section.getBoundingClientRect();
        if (r.top <= line && r.bottom > line) mode = section.getAttribute('data-nav') || mode;
      });
      if (nav.getAttribute('data-mode') !== mode) nav.setAttribute('data-mode', mode);
    }
    if (window.innerWidth > 860 && chapters.length > 1) {
      for (var i = 0; i < chapters.length - 1; i++) {
        var nextTop = chapters[i + 1].getBoundingClientRect().top;
        var progress = clamp01((viewportHeight() - nextTop) / Math.max(1, viewportHeight() - (nav ? nav.offsetHeight : 48)));
        chapters[i].style.setProperty('--covered', progress.toFixed(4));
      }
    }
  }

  function render() {
    rafPending = false;
    if (!reduceMotion) {
      currentY += (targetY - currentY) * 0.14;
      if (Math.abs(targetY - currentY) < 0.35) currentY = targetY;
    } else {
      currentY = targetY;
    }
    updateChoreography(currentY);
    if (currentY !== targetY && !reduceMotion) requestFrame();
  }
  function requestFrame() {
    if (rafPending) return;
    rafPending = true;
    window.requestAnimationFrame(render);
  }
  function onScroll() {
    targetY = window.pageYOffset || 0;
    if (reduceMotion) render(); else requestFrame();
  }
  window.addEventListener('scroll', onScroll, { passive: true });
  window.addEventListener('resize', function () {
    targetY = window.pageYOffset || 0;
    if (reduceMotion) { currentY = targetY; updateChoreography(targetY); }
    else requestFrame();
  });
  currentY = targetY;
  updateChoreography(currentY);

  /* 2b · Pointer-responsive tilt / spotlight (fine pointers only) ---------- */
  var hoverFine = window.matchMedia && window.matchMedia('(hover: hover) and (pointer: fine)').matches;
  if (!reduceMotion && hoverFine) {
    var heroStage = document.querySelector('.hero-stage');
    if (hero && heroStage) {
      var heroTiltFrame = null;
      hero.addEventListener('pointermove', function (event) {
        if (event.pointerType === 'touch') return;
        var rect = hero.getBoundingClientRect();
        var nx = clamp01((event.clientX - rect.left) / Math.max(1, rect.width)) - 0.5;
        var ny = clamp01((event.clientY - rect.top) / Math.max(1, rect.height)) - 0.5;
        if (heroTiltFrame) return;
        heroTiltFrame = window.requestAnimationFrame(function () {
          heroTiltFrame = null;
          heroStage.style.setProperty('--hero-ry', (nx * 5).toFixed(2) + 'deg');
          heroStage.style.setProperty('--hero-rx', (-ny * 3.5).toFixed(2) + 'deg');
        });
      });
      hero.addEventListener('pointerleave', function () {
        if (heroTiltFrame) {
          window.cancelAnimationFrame(heroTiltFrame);
          heroTiltFrame = null;
        }
        heroStage.style.setProperty('--hero-ry', '0deg');
        heroStage.style.setProperty('--hero-rx', '0deg');
      });
    }

    var bentoCards = Array.prototype.slice.call(document.querySelectorAll('.bento-card'));
    bentoCards.forEach(function (card) {
      var frame = null;
      var nx = 0.5;
      var ny = 0.5;
      card.addEventListener('pointermove', function (event) {
        if (event.pointerType === 'touch') return;
        var rect = card.getBoundingClientRect();
        nx = clamp01((event.clientX - rect.left) / Math.max(1, rect.width));
        ny = clamp01((event.clientY - rect.top) / Math.max(1, rect.height));
        if (frame) return;
        frame = window.requestAnimationFrame(function () {
          frame = null;
          card.style.setProperty('--rx', ((0.5 - ny) * 4).toFixed(2) + 'deg');
          card.style.setProperty('--ry', ((nx - 0.5) * 5).toFixed(2) + 'deg');
          card.style.setProperty('--mx', (nx * 100).toFixed(1) + '%');
          card.style.setProperty('--my', (ny * 100).toFixed(1) + '%');
        });
      });
      card.addEventListener('pointerleave', function () {
        if (frame) {
          window.cancelAnimationFrame(frame);
          frame = null;
        }
        card.style.setProperty('--rx', '0deg');
        card.style.setProperty('--ry', '0deg');
        card.style.setProperty('--mx', '50%');
        card.style.setProperty('--my', '50%');
      });
    });
  }

  /* 3 · Latest GitHub release → direct download links --------------------- */
  var REPO = 'yzsm385/JLUGate';
  var API = 'https://api.github.com/repos/' + REPO + '/releases/latest';
  var RELEASES = 'https://github.com/' + REPO + '/releases';
  var LATEST_PAGE = RELEASES + '/latest';
  var CACHE_KEY = 'jlugate-home-release-v1';
  var releaseInfo = null;
  var releaseRequest = null;

  function parseRelease(json) {
    if (!json || !json.tag_name) return null;
    var assets = Array.isArray(json.assets) ? json.assets : [];
    function urlOf(test) {
      var asset = assets.find(function (item) { return test(String(item.name || '')); });
      return asset && asset.browser_download_url ? asset.browser_download_url : null;
    }
    return {
      tag: String(json.tag_name),
      html: json.html_url || LATEST_PAGE,
      zip: urlOf(function (name) { return /^JLU-Gate-v[^/]+\.zip$/i.test(name) && !/compat/i.test(name); }),
      dmg: urlOf(function (name) { return /^JLU-Gate-v[^/]+\.dmg$/i.test(name); })
    };
  }
  function readCachedRelease() {
    try {
      var saved = JSON.parse(sessionStorage.getItem(CACHE_KEY) || 'null');
      if (saved && saved.info && saved.info.tag && (Date.now() - saved.at) < 15 * 60 * 1000) return saved.info;
    } catch (e) { /* private browsing or blocked storage */ }
    return null;
  }
  function writeCachedRelease(info) {
    try { sessionStorage.setItem(CACHE_KEY, JSON.stringify({ at: Date.now(), info: info })); } catch (e) {}
  }
  function applyRelease() {
    if (!releaseInfo) return;
    document.querySelectorAll('[data-release-version]').forEach(function (el) { el.textContent = releaseInfo.tag; });
    document.querySelectorAll('[data-release-tag]').forEach(function (el) { el.textContent = releaseInfo.tag; });
    setHref('[data-download-app]', releaseInfo.zip);
    setHref('[data-download-dmg]', releaseInfo.dmg);
  }
  function setHref(selector, url) {
    if (!url) return;
    document.querySelectorAll(selector).forEach(function (a) {
      a.href = url;
      a.dataset.downloadReady = '1';
    });
  }
  function fetchLatestRelease() {
    var cached = readCachedRelease();
    if (cached) {
      releaseInfo = cached;
      applyRelease();
      return Promise.resolve(cached);
    }
    if (releaseRequest) return releaseRequest;
    var controller = typeof AbortController !== 'undefined' ? new AbortController() : null;
    var timer = controller ? window.setTimeout(function () { controller.abort(); }, 7000) : null;
    releaseRequest = fetch(API, {
      headers: { Accept: 'application/vnd.github+json' },
      signal: controller ? controller.signal : undefined
    }).then(function (response) {
      if (!response.ok) throw new Error('GitHub release request failed: ' + response.status);
      return response.json();
    }).then(function (json) {
      var info = parseRelease(json);
      if (!info) throw new Error('No release found');
      releaseInfo = info;
      writeCachedRelease(info);
      applyRelease();
      return info;
    }).finally(function () {
      if (timer) window.clearTimeout(timer);
      releaseRequest = null;
    });
    return releaseRequest;
  }
  function goToLatestDownload(event) {
    var anchor = event.currentTarget;
    if (anchor.dataset.downloadReady === '1' && anchor.href) return; // default navigation to direct asset
    event.preventDefault();
    var fallback = anchor.href || LATEST_PAGE;
    var request = releaseRequest || (releaseInfo ? Promise.resolve(releaseInfo) : fetchLatestRelease());
    request.then(function (info) {
      var target = (anchor.hasAttribute('data-download-dmg') ? (info.dmg || info.zip) : (info.zip || info.dmg)) || info.html || fallback;
      window.location.assign(target);
    }).catch(function () {
      window.location.assign(fallback || LATEST_PAGE);
    });
  }
  document.querySelectorAll('[data-download-dmg], [data-download-app]').forEach(function (anchor) {
    anchor.addEventListener('click', goToLatestDownload);
  });
  if ('requestIdleCallback' in window) {
    window.requestIdleCallback(fetchLatestRelease, { timeout: 1800 });
  } else {
    window.addEventListener('load', fetchLatestRelease, { once: true });
  }
})();
