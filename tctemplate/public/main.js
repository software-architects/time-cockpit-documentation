// time cockpit customizations for the docfx "modern" template.
// Options reference: https://dotnet.github.io/docfx/docs/template.html

export default {
  defaultTheme: 'auto',
  // Lightbox: the template default wraps every image larger than 200px in a link that opens the file in a new tab.
  // Switched off here; start() opens such images in a lightbox dialog instead, like the website (imageZoom below).
  showLightbox: () => false,
  start: () => {
    // The modern template renders ```mermaid blocks into <pre class="mermaid"> and
    // re-renders them on theme changes. This adds a zoom toolbar and drag-to-pan
    // around each diagram and keeps the zoom level across re-renders.
    const minZoom = 0.5;
    const maxZoom = 3;
    const zoomStep = 0.25;
    const clamp = (z) => Math.min(maxZoom, Math.max(minZoom, z));

    const applyZoom = (figure, zoom) => {
      const z = clamp(zoom);
      figure.dataset.zoom = z.toFixed(2);
      const svg = figure.querySelector('pre.mermaid svg');
      const viewport = figure.querySelector('.mermaid-viewport');
      if (svg && viewport) {
        // Pixel widths: a percentage would resolve against the <pre>, not the viewport.
        svg.style.width = z === 1 ? '100%' : `${Math.round(viewport.clientWidth * z)}px`;
        svg.style.maxWidth = 'none';
        svg.style.height = 'auto';
      }
      const label = figure.querySelector('.mermaid-zoom-level');
      if (label) label.textContent = `${Math.round(z * 100)}%`;
    };

    const attachPan = (viewport) => {
      let pointerId = null, startX = 0, startY = 0, startLeft = 0, startTop = 0;
      const end = () => { pointerId = null; viewport.classList.remove('is-dragging'); };
      viewport.addEventListener('pointerdown', (e) => {
        if (e.button !== 0) return;
        pointerId = e.pointerId;
        startX = e.clientX; startY = e.clientY;
        startLeft = viewport.scrollLeft; startTop = viewport.scrollTop;
        viewport.classList.add('is-dragging');
        viewport.setPointerCapture(e.pointerId);
        e.preventDefault();
      });
      viewport.addEventListener('pointermove', (e) => {
        if (pointerId !== e.pointerId) return;
        viewport.scrollLeft = startLeft - (e.clientX - startX);
        viewport.scrollTop = startTop - (e.clientY - startY);
        e.preventDefault();
      });
      viewport.addEventListener('pointerup', (e) => {
        if (pointerId === e.pointerId) { viewport.releasePointerCapture(e.pointerId); end(); }
      });
      viewport.addEventListener('pointercancel', end);
      viewport.addEventListener('lostpointercapture', end);
      viewport.addEventListener('dragstart', (e) => e.preventDefault());
    };

    const wrap = (pre) => {
      if (pre.closest('.mermaid-figure')) return;
      const figure = document.createElement('figure');
      figure.className = 'mermaid-figure';
      figure.dataset.zoom = '1';

      const toolbar = document.createElement('div');
      toolbar.className = 'mermaid-toolbar';
      toolbar.innerHTML =
        '<button type="button" class="btn btn-sm btn-outline-secondary" data-mermaid-zoom="out" aria-label="Zoom out">-</button>' +
        '<span class="mermaid-zoom-level" aria-live="polite">100%</span>' +
        '<button type="button" class="btn btn-sm btn-outline-secondary" data-mermaid-zoom="in" aria-label="Zoom in">+</button>' +
        '<button type="button" class="btn btn-sm btn-outline-secondary" data-mermaid-zoom="reset" aria-label="Reset zoom">Reset</button>';
      toolbar.addEventListener('click', (e) => {
        const button = e.target.closest('[data-mermaid-zoom]');
        if (!button) return;
        const current = Number.parseFloat(figure.dataset.zoom || '1');
        const action = button.dataset.mermaidZoom;
        applyZoom(figure, action === 'in' ? current + zoomStep : action === 'out' ? current - zoomStep : 1);
      });

      const viewport = document.createElement('div');
      viewport.className = 'mermaid-viewport';
      attachPan(viewport);

      pre.replaceWith(figure);
      viewport.appendChild(pre);
      figure.append(toolbar, viewport);

      // Re-apply the zoom whenever the template swaps the SVG (theme change).
      new MutationObserver(() => applyZoom(figure, Number.parseFloat(figure.dataset.zoom || '1')))
        .observe(pre, { childList: true });
      applyZoom(figure, 1);
    };

    const wrapAll = () => document.querySelectorAll('article pre.mermaid').forEach(wrap);

    // The navbar is rendered from toc.yml without honoring "target", so open
    // external navbar entries (e.g. the website link) in a new tab.
    const externalNavLinks = () => {
      document.querySelectorAll('#navbar a[href^="http"]').forEach((a) => {
        if (a.hostname !== location.hostname && a.target !== '_blank') {
          a.target = '_blank';
          a.rel = 'noopener';
        }
      });
    };

    // Consent-gated videos. Markup in Markdown:
    //   <div class="tc-video" data-youtube="ID" data-title="..." data-poster="images/x.jpg"></div>
    //   <div class="tc-video" data-vimeo="ID" ...></div>
    // Until "External Media" consent (window.cookieConsent.externalmedia, set by the
    // Silktide config in _master.tmpl) only a local poster/placeholder is shown; the
    // iframe is created on consent and removed again when consent is withdrawn.
    const embedUrl = (el, autoplay) => {
      if (el.dataset.youtube) {
        return `https://www.youtube-nocookie.com/embed/${el.dataset.youtube}?rel=0${autoplay ? '&autoplay=1' : ''}`;
      }
      if (el.dataset.vimeo) {
        return `https://player.vimeo.com/video/${el.dataset.vimeo}?dnt=1&badge=0${autoplay ? '&autoplay=1' : ''}`;
      }
      return null;
    };

    const renderVideos = () => {
      const granted = !!(window.cookieConsent && window.cookieConsent.externalmedia);
      document.querySelectorAll('.tc-video[data-youtube], .tc-video[data-vimeo]').forEach((el) => {
        const title = el.dataset.title || 'Video';
        if (granted) {
          if (el.querySelector('iframe')) return;
          const autoplay = el.hasAttribute('data-autoplay');
          el.removeAttribute('data-autoplay');
          el.innerHTML = '';
          const iframe = document.createElement('iframe');
          iframe.src = embedUrl(el, autoplay);
          iframe.title = title;
          iframe.loading = 'lazy';
          iframe.allow = 'autoplay; fullscreen; picture-in-picture';
          iframe.allowFullscreen = true;
          iframe.referrerPolicy = 'strict-origin-when-cross-origin';
          el.appendChild(iframe);
        } else {
          if (el.querySelector('.tc-video-gate')) return;
          el.innerHTML = '';
          const gate = document.createElement('a');
          gate.className = 'tc-video-gate';
          gate.href = '#';
          gate.title = 'Please accept cookies to display the video.';
          if (el.dataset.poster) {
            const img = document.createElement('img');
            img.src = el.dataset.poster;
            img.alt = `Video: ${title}`;
            img.loading = 'lazy';
            gate.appendChild(img);
          }
          const play = document.createElement('span');
          play.className = 'tc-video-play';
          play.setAttribute('aria-hidden', 'true');
          play.innerHTML = '<i class="bi bi-play-fill"></i>';
          const hint = document.createElement('span');
          hint.className = 'tc-video-hint';
          hint.textContent = 'Please accept cookies to display the video.';
          gate.append(play, hint);
          gate.addEventListener('click', (e) => {
            e.preventDefault();
            el.setAttribute('data-autoplay', '');
            if (typeof window.renewCookieConsent === 'function') window.renewCookieConsent();
          });
          el.appendChild(gate);
        }
      });
    };
    window.addEventListener('cookieConsentChanged', renderVideos);

    // Structured data (schema.org JSON-LD) for search engines. Built here rather than
    // in the template so titles and descriptions are taken from the parsed DOM and
    // serialized safely. The breadcrumb is rendered asynchronously by the template,
    // so its block is added once the breadcrumb has items.
    const PAGE_LANG = (document.documentElement.lang || 'en').toLowerCase().slice(0, 2);
    const SITE = PAGE_LANG === 'de' ? 'https://docs.timecockpit.com/de/' : 'https://docs.timecockpit.com/';
    const ORG = { '@id': 'https://www.timecockpit.com/#organization' };
    // Writes or updates one JSON-LD block; unchanged content is left alone.
    const addJsonLd = (id, data) => {
      const json = JSON.stringify({ '@context': 'https://schema.org', ...data });
      let s = document.getElementById(id);
      if (s && s.textContent === json) return;
      if (!s) {
        s = document.createElement('script');
        s.type = 'application/ld+json';
        s.id = id;
        document.head.appendChild(s);
      }
      s.textContent = json;
    };
    const canonical = () => document.querySelector('link[rel=canonical]')?.href || location.href;
    const metaContent = (name) => document.querySelector(`meta[name="${name}"]`)?.content || '';

    const pageJsonLd = () => {
      const isApi = document.body.dataset.yamlMime === 'ManagedReference';
      const isFaq = metaContent('docfx:faq') === 'true';
      const title = (document.querySelector('article h1')?.textContent || document.title).trim();
      const description = metaContent('description');
      const url = canonical();
      const graph = [
        { '@type': 'Organization', '@id': ORG['@id'], name: 'software architects gmbh', url: 'https://www.timecockpit.com/' },
        { '@type': 'WebSite', '@id': SITE + '#website', url: SITE, name: PAGE_LANG === 'de' ? 'time cockpit Dokumentation' : 'time cockpit documentation', inLanguage: PAGE_LANG, publisher: ORG },
        {
          '@type': isApi ? 'WebPage' : (isFaq ? 'FAQPage' : 'TechArticle'),
          '@id': url + '#page',
          url,
          headline: title,
          name: title,
          ...(description ? { description } : {}),
          inLanguage: PAGE_LANG,
          isPartOf: { '@id': SITE + '#website' },
          publisher: ORG,
          ...(isFaq ? { mainEntity: faqEntities() } : {})
        }
      ];
      addJsonLd('tc-jsonld-page', { '@graph': graph });
    };

    // FAQ pages (front matter faq: true): every h3 is a question, the content up to
    // the next heading is its answer.
    const faqEntities = () => {
      const out = [];
      document.querySelectorAll('article h3').forEach((h) => {
        const parts = [];
        for (let el = h.nextElementSibling; el && !/^H[1-6]$/.test(el.tagName); el = el.nextElementSibling) {
          parts.push(el.textContent.replace(/\s+/g, ' ').trim());
        }
        const answer = parts.join(' ').trim();
        if (answer) {
          out.push({ '@type': 'Question', name: h.textContent.trim(), acceptedAnswer: { '@type': 'Answer', text: answer.slice(0, 2000) } });
        }
      });
      return out;
    };

    const breadcrumbJsonLd = () => {
      const crumbs = [...document.querySelectorAll('#breadcrumb .breadcrumb-item')];
      if (!crumbs.length) return;
      const items = crumbs.map((el, i) => {
        const a = el.querySelector('a');
        const href = a ? a.href.split(/[?#]/)[0] : null;
        return { '@type': 'ListItem', position: i + 1, name: el.textContent.trim(), ...(href ? { item: href } : {}) };
      }).filter((it) => it.name);
      const title = (document.querySelector('article h1')?.textContent || '').trim();
      if (title && items[items.length - 1]?.name !== title) {
        items.push({ '@type': 'ListItem', position: items.length + 1, name: title, item: canonical() });
      }
      if (items.length >= 2) addJsonLd('tc-jsonld-breadcrumb', { '@type': 'BreadcrumbList', itemListElement: items });
    };

    // Language preference. The API reference exists only in English. Visitors who chose
    // German get the English API pages (same URL, no /de/), but the switch keeps showing
    // DE and the navbar leads back to the German documentation.
    const LANG_KEY = 'tc-lang';
    const readLang = () => { try { return localStorage.getItem(LANG_KEY); } catch { return null; } };
    const writeLang = (lang) => { try { localStorage.setItem(LANG_KEY, lang); } catch { /* storage blocked */ } };
    const isApiPage = location.pathname.startsWith('/api/') || !!document.querySelector('meta[name="docfx:api"]');
    if (!isApiPage) writeLang(document.documentElement.lang === 'de' ? 'de' : 'en');

    const DE_NAV = {
      'Product Documentation': ['Produktdokumentation', '/de/doc/erste-schritte/ueberblick.html'],
      'API Documentation': ['API-Dokumentation', null],
      'Time Cockpit Website': ['Time Cockpit Website', 'https://www.timecockpit.com/de/'],
    };
    const apiLanguage = () => {
      if (!isApiPage) return;
      const lang = readLang() === 'de' ? 'de' : 'en';
      const box = document.querySelector('.tc-lang');
      if (box && box.dataset.apiLang !== lang) {
        box.dataset.apiLang = lang;
        const item = (l) => l === lang
          ? `<span class="tc-lang-link active" lang="${l}" aria-current="true">${l.toUpperCase()}</span>`
          : `<a class="tc-lang-link" data-lang="${l}" lang="${l}" hreflang="${l}" href="${location.pathname}">${l.toUpperCase()}</a>`;
        box.innerHTML = item('en') + item('de');
        box.title = lang === 'de' ? 'Die API-Referenz gibt es nur auf Englisch.' : '';
      }
      // Navbar entries are rendered by the template from /toc.json (English).
      document.querySelectorAll('#navbar a.nav-link').forEach((a) => {
        if (!a.dataset.enText) { a.dataset.enText = a.textContent.trim(); a.dataset.enHref = a.getAttribute('href'); }
        const de = DE_NAV[a.dataset.enText];
        const [text, href] = lang === 'de' && de ? [de[0], de[1] || a.dataset.enHref] : [a.dataset.enText, a.dataset.enHref];
        if (a.textContent.trim() !== text) a.textContent = text;
        if (a.getAttribute('href') !== href) a.setAttribute('href', href);
      });
    };
    document.addEventListener('click', (e) => {
      const link = e.target.closest && e.target.closest('a.tc-lang-link[data-lang]');
      if (!link) return;
      writeLang(link.dataset.lang);
      if (isApiPage) { e.preventDefault(); apiLanguage(); }
    });

    // Download clicks. Installers are files, not pages, so page views never show them:
    // report one download_click to Simple Analytics (production hosts only) and, after
    // analytics consent, to GA4. /download/sidekick-preview/ is deliberately not counted.
    const downloadParams = (href) => {
      let url;
      try { url = new URL(href, location.href); } catch { return null; }
      const path = url.host + url.pathname;
      const file = url.pathname.split('/').pop();
      if (path.includes('/download/sidekick/')) {
        if (file.includes('-win-')) return { product: 'sidekick', platform: 'windows', file };
        if (file.includes('-osx-arm64-')) return { product: 'sidekick', platform: 'macos-arm64', file };
        if (file.includes('-osx-x64-')) return { product: 'sidekick', platform: 'macos-x64', file };
        return null;
      }
      if (path.includes('update.timecockpit.com/general/') && url.pathname.endsWith('Setup.exe')) {
        return { product: 'fullclient', platform: 'windows', file };
      }
      return null;
    };
    document.addEventListener('click', (e) => {
      const link = e.target.closest && e.target.closest('a[href]');
      const params = link && downloadParams(link.href);
      if (!params) return;
      // Separate try blocks: a failing tracker must neither block the other nor the download.
      try {
        if (window.isProductionHost && window.isProductionHost() && typeof window.sa_event === 'function') window.sa_event('download_click', params);
      } catch { /* ignore */ }
      try {
        if (window.hasAnalyticsConsent && window.hasAnalyticsConsent() && typeof window.gtag === 'function') window.gtag('event', 'download_click', params);
      } catch { /* ignore */ }
    }, true);

    // Download block for an installer that exists per platform (the sidekick installation pages), like the download
    // section of www.timecockpit.com/sidekick. Markup in Markdown: <div class="tc-dl" data-tc-download> with one
    // a.tc-dl-main per installer (data-dl="win|arm|x86"; the first one is shown without JavaScript), the same
    // installers as links in .tc-dl-others, and hints in [data-dl-hint="mac|mobile|desktop"].
    // The installer is picked from what the browser says about itself; nothing is sent or stored:
    // - Windows, or a system the browser does not name: Windows stays the button.
    // - Mac: Apple silicon, with the hint how to check. Chromium browsers report the architecture on request, so an
    //   Intel Mac gets its installer there; Safari and Firefox report "Intel" on every Mac.
    // - Phone or tablet (an iPad counts as a Mac with touch), Linux, ChromeOS: no button, every installer is a link.
    // The outcome goes to data-choice ("installer", "unsure", "none"); until then main.css keeps the block invisible.
    const chooseDownload = (root) => {
      const uad = navigator.userAgentData;
      const ua = navigator.userAgent || '';
      const platform = (uad && uad.platform) || navigator.platform || '';
      const isMac = /mac/i.test(platform);
      const isWindows = /win/i.test(platform);
      const mobile = !!(uad && uad.mobile) || /android|iphone|ipad|ipod/i.test(ua) || (isMac && navigator.maxTouchPoints > 1);
      const otherDesktop = !mobile && !isMac && !isWindows && /linux|cros|x11|bsd/i.test(`${platform} ${ua}`);
      const hint = (kind, show) => {
        const el = root.querySelector(`[data-dl-hint="${kind}"]`);
        if (el) el.hidden = !show;
      };
      const show = (key) => {
        root.querySelectorAll('[data-dl]').forEach((el) => {
          const same = el.dataset.dl === key;
          el.hidden = el.classList.contains('tc-dl-main') ? !same : same;
        });
      };

      if (mobile || otherDesktop) {
        root.querySelectorAll('.tc-dl-main').forEach((el) => { el.hidden = true; });
        root.querySelectorAll('.tc-dl-others [data-dl]').forEach((el) => { el.hidden = false; });
        const label = root.querySelector('.tc-dl-others [data-mobile-label]');
        if (label) label.textContent = label.dataset.mobileLabel;
        hint(otherDesktop && root.querySelector('[data-dl-hint="desktop"]') ? 'desktop' : 'mobile', true);
        root.dataset.choice = 'none';
        return;
      }
      if (!isMac) {
        root.dataset.choice = isWindows ? 'installer' : 'unsure';
        return;
      }
      show('arm');
      hint('mac', true);
      root.dataset.choice = 'unsure';
      if (uad && typeof uad.getHighEntropyValues === 'function') {
        uad.getHighEntropyValues(['architecture']).then((v) => {
          if (v.architecture !== 'x86' && v.architecture !== 'arm') return;
          show(v.architecture);
          hint('mac', false);
          root.dataset.choice = 'installer';
        }).catch(() => { /* keep Apple silicon with the hint */ });
      }
    };
    const downloads = () => {
      document.querySelectorAll('[data-tc-download]:not([data-choice])').forEach((root) => {
        try {
          chooseDownload(root);
        } finally {
          // never leave the block invisible, whatever went wrong
          if (!root.dataset.choice) root.dataset.choice = 'unsure';
        }
      });
    };

    // Click-to-enlarge for screenshots, as on the website (TimeCockpit.WebsiteV2, src/scripts/image-lightbox.ts and
    // .image-zoom / .image-lightbox in _user.scss): an article image larger than 200 px in both directions becomes a
    // button with a magnifier badge; a click opens the picture in one shared <dialog> per page, created on the first
    // click. A click anywhere in the dialog or Esc closes it. Images that are already links, video posters and
    // pictures inside a <picture> stay as they are.
    const minZoomSize = 200;
    const isGerman = () => document.documentElement.lang.startsWith('de') || location.pathname.startsWith('/de/');
    let lightbox;
    const getLightbox = () => {
      if (lightbox) return lightbox;
      lightbox = document.createElement('dialog');
      lightbox.className = 'image-lightbox';
      lightbox.innerHTML =
        `<button type="button" class="image-lightbox-close" aria-label="${isGerman() ? 'Schließen' : 'Close'}">&times;</button>` +
        '<img alt="" />';
      // clicks on the backdrop, the picture or the close button all close the dialog
      lightbox.addEventListener('click', () => lightbox.close());
      lightbox.addEventListener('close', () => document.documentElement.classList.remove('image-lightbox-open'));
      document.body.appendChild(lightbox);
      return lightbox;
    };
    const openLightbox = (src, alt) => {
      const dialog = getLightbox();
      const img = dialog.querySelector('img');
      img.src = src;
      img.alt = alt || '';
      document.documentElement.classList.add('image-lightbox-open');
      dialog.showModal();
    };
    const zoomBadge =
      '<span class="image-zoom-badge" aria-hidden="true">' +
      '<svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round">' +
      '<circle cx="10.5" cy="10.5" r="6.5" /><path d="M15.5 15.5 21 21M10.5 7.5v6M7.5 10.5h6" /></svg></span>';
    const makeZoomable = (img) => {
      if (img.naturalWidth <= minZoomSize || img.naturalHeight <= minZoomSize) return;
      const button = document.createElement('button');
      button.type = 'button';
      button.className = 'image-zoom';
      button.setAttribute('aria-label', isGerman() ? 'Bild vergrößern' : 'Enlarge image');
      img.replaceWith(button);
      button.appendChild(img);
      button.insertAdjacentHTML('beforeend', zoomBadge);
      button.addEventListener('click', () => openLightbox(img.currentSrc || img.src, img.alt));
    };
    // Screenshot frame (main.css .tc-frame), the same as on the website. Left out: small pictures (badges, icons,
    // cut-outs, also big ones shown as a thin strip), pictures whose corners are transparent and the screenshots
    // in ownFrameImages, because they bring their own frame, window border or shadow. Documents such as a PDF page
    // get the paper variant with tighter corners. AGENTS.md describes when to add a file to one of the two lists.
    const minFrameWidth = 300;
    // Height at a typical desktop article width (about 800 px, or the image's width attribute). Calculated rather
    // than measured, so a picture is framed or not on every device and at every window size.
    const minFrameHeight = 80;
    const frameRefWidth = 800;
    // whole Windows windows with title bar and border (classic client, setup wizard, Excel, MCPJam, the sidekick
    // pairing question); path below doc/. A German screenshot of its own lives below de/doc/: for the sidekick
    // folder, which keeps its name in German, that path counts as well.
    const ownFrameImages = [
      'data-exchange/images/quick-export.png', 'data-exchange/images/customer-excel.png',
      'data-model-customization/images/edit-entity.png', 'data-model-customization/images/edit-project.png',
      'data-model-customization/images/default-permissions-app-timesheet.png',
      'data-model-customization/images/list-hyperlink.png', 'data-model-customization/images/modal-form.png',
      'data-model-customization/images/docked-form.png', 'data-model-customization/images/list-with-filter.png',
      'data-model-customization/images/admin-view.png', 'data-model-customization/images/back-office-view.png',
      'data-model-customization/images/wc-edit-permission.png',
      'data-model-customization/images/read-permission-on-budget.png',
      'data-model-customization/images/project-list-comparison.png',
      'getting-started/images/configuration-step-1.png', 'getting-started/images/configuration-step-2.png',
      'getting-started/images/configuration-step-3.png', 'getting-started/images/configuration-step-4.png',
      'getting-started/images/configuration-step-5.png', 'getting-started/images/configuration-step-6.png',
      'getting-started/images/installer.png',
      'getting-started/troubleshooting/images/next-button-missing-en.png',
      'getting-started/troubleshooting/images/send-log-files-en.png',
      'mcp/images/mcpjam-oauth-setup.png', 'mcp/images/mcpjam-headers-setup.png',
      'signal-tracker/images/general-options.png', 'signal-tracker/images/signal-processing-options.png',
      'signal-tracker/images/signal-tracker-config.png', 'signal-tracker/images/delete-signals.png',
      'sidekick/images/pairing-question-window.png',
    ].flatMap((p) => ['/doc/' + p, ...(p.startsWith('sidekick/') ? ['/de/doc/' + p] : [])]);
    const paperImages = [
      '/employee-time-tracking/images/time-report.png',
      '/arbeitszeiterfassung/images/time-report.png',
      '/wc-work-from-home-time-report-pdf.png',
      '/invoice-report.png',
    ];
    const hasTransparentCorner = (img) => {
      if (/\.jpe?g$/i.test(new URL(img.currentSrc || img.src).pathname)) return false;
      try {
        const canvas = document.createElement('canvas');
        canvas.width = canvas.height = 1;
        const ctx = canvas.getContext('2d', { willReadFrequently: true });
        const w = img.naturalWidth - 1;
        const h = img.naturalHeight - 1;
        return [[0, 0], [w, 0], [0, h], [w, h]].some(([x, y]) => {
          ctx.clearRect(0, 0, 1, 1);
          ctx.drawImage(img, x, y, 1, 1, 0, 0, 1, 1);
          return ctx.getImageData(0, 0, 1, 1).data[3] < 200;
        });
      } catch {
        // A picture from another site may be transparent, so it stays unframed. Our own pictures are screenshots;
        // when the browser blocks reading them (privacy settings), they still get the frame.
        return new URL(img.currentSrc || img.src).origin !== location.origin;
      }
    };
    const frameImage = (img) => {
      const url = new URL(img.currentSrc || img.src);
      const path = url.pathname;
      const widthAttr = Number(img.getAttribute('width')); // NaN for "50%": then the article width counts
      const refWidth = Math.min(img.naturalWidth, widthAttr > 0 ? widthAttr : frameRefWidth);
      const refHeight = (refWidth * img.naturalHeight) / img.naturalWidth;
      if (img.naturalWidth < minFrameWidth || refHeight < minFrameHeight) return;
      if (ownFrameImages.includes(path) || hasTransparentCorner(img)) return;
      img.classList.add('tc-frame');
      if (paperImages.some((p) => path.endsWith(p))) img.classList.add('tc-frame-paper');
    };
    const imageZoom = () => {
      document.querySelectorAll('article img[src]:not([data-tc-zoom])').forEach((img) => {
        img.dataset.tcZoom = '';
        if (img.closest('picture, .tc-video')) return;
        const prepare = () => {
          frameImage(img);
          if (!img.closest('a, button')) makeZoomable(img);
        };
        if (img.complete && img.naturalWidth) prepare();
        else img.addEventListener('load', prepare, { once: true });
      });
    };

    // Check/cross lists. In Markdown they stay plain lists whose items start with ✓, ✗ or ⚠ (readable in llms.txt);
    // here a list in which every item starts with one of them gets the class tc-marks, the character becomes an
    // icon in place of the bullet (main.css), and screen readers hear a word instead of "check mark".
    const markKinds = { '✓': 'yes', '✗': 'no', '⚠': 'warn' };
    const markIcons = { yes: 'bi-check-lg', no: 'bi-x-lg', warn: 'bi-exclamation-triangle' };
    const markWords = () => (isGerman()
      ? { yes: 'Ja: ', no: 'Nein: ', warn: 'Achtung: ' }
      : { yes: 'Yes: ', no: 'No: ', warn: 'Caution: ' });
    const markPattern = /^\s*([✓✗⚠])\uFE0F?\s*/u;
    // The text node a mark would start: the first non-blank child, or the first child of a leading <p>
    // (a loose list, with blank lines between its items, wraps every item in a paragraph).
    const leadingText = (el) => {
      let n = el.firstChild;
      while (n && n.nodeType === Node.TEXT_NODE && !n.textContent.trim()) n = n.nextSibling;
      if (n && n.nodeType === Node.ELEMENT_NODE && n.tagName === 'P') n = n.firstChild;
      return n && n.nodeType === Node.TEXT_NODE && markPattern.test(n.textContent) ? n : null;
    };
    // Takes the mark character off the text node and returns the icon with the word for screen readers.
    const takeMark = (textNode, words) => {
      const kind = markKinds[textNode.textContent.match(markPattern)[1]];
      textNode.textContent = textNode.textContent.replace(markPattern, '');
      const mark = document.createElement('span');
      mark.className = 'tc-mark';
      mark.dataset.mark = kind;
      mark.innerHTML = `<i class="bi ${markIcons[kind]}" aria-hidden="true"></i><span class="visually-hidden">${words[kind]}</span>`;
      return mark;
    };
    const markLists = () => {
      const words = markWords();
      document.querySelectorAll('article ul:not(.tc-marks):not([data-tc-marks-checked])').forEach((ul) => {
        ul.dataset.tcMarksChecked = '';
        const items = [...ul.children].filter((li) => li.tagName === 'LI');
        const leads = items.map(leadingText);
        if (!items.length || leads.some((n) => !n)) return;
        ul.classList.add('tc-marks');
        items.forEach((li, i) => {
          const mark = takeMark(leads[i], words);
          const text = document.createElement('span');
          while (li.firstChild) text.appendChild(li.firstChild);
          li.append(mark, text);
        });
      });
      // Table cells that start with ✓, ✗ or ⚠ ("✓ Full support") get the same icon in front of their words.
      document.querySelectorAll('article td:not([data-tc-marks-checked])').forEach((td) => {
        td.dataset.tcMarksChecked = '';
        const lead = leadingText(td);
        if (!lead) return;
        td.classList.add('tc-mark-cell');
        lead.parentNode.insertBefore(takeMark(lead, words), lead);
      });
    };

    pageJsonLd();
    const update = () => { wrapAll(); externalNavLinks(); renderVideos(); breadcrumbJsonLd(); apiLanguage(); downloads(); imageZoom(); markLists(); };
    update();
    new MutationObserver(update).observe(document.body, { childList: true, subtree: true });
  }
}
