/*!
 * Live2D Widget
 * https://github.com/stevenjoezhang/live2d-widget
 */

// Recommended to use absolute path for live2d_path parameter
// live2d_path 参数建议使用绝对路径
const live2d_path = '/live2d-widget/';

// Method to encapsulate asynchronous resource loading
// 封装异步加载资源的方法
function loadExternalResource(url, type) {
  return new Promise((resolve, reject) => {
    let tag;

    if (type === 'css') {
      tag = document.createElement('link');
      tag.rel = 'stylesheet';
      tag.href = url;
    }
    else if (type === 'js') {
      tag = document.createElement('script');
      tag.type = 'module';
      tag.src = url;
    }
    if (tag) {
      tag.onload = () => resolve(url);
      tag.onerror = () => reject(url);
      document.head.appendChild(tag);
    }
  });
}

let __waifuTipsTimer = null;
function waifuSay(text, timeout = 4000) {
  const tips = document.getElementById('waifu-tips');
  if (!tips) return;
  if (__waifuTipsTimer) {
    clearTimeout(__waifuTipsTimer);
    __waifuTipsTimer = null;
  }
  tips.innerHTML = text;
  tips.classList.add('waifu-tips-active');
  __waifuTipsTimer = setTimeout(() => {
    tips.classList.remove('waifu-tips-active');
  }, timeout);
}

function isMobileDevice() {
  try {
    if (window.matchMedia && window.matchMedia('(max-width: 767px)').matches) return true;
    if (typeof screen !== 'undefined' && screen.width < 768) return true;
  } catch (e) {
  }
  return false;
}

function registerWaifuAssistant() {
  if (window.WaifuAssistant) return;

  const randomPick = (arr) => arr[Math.floor(Math.random() * arr.length)];
  const safe = (s) => (typeof s === 'string' ? s : '');

  let suppressRouteUntil = 0;

  const ensureWaifuVisible = () => {
    try {
      if (isMobileDevice() && localStorage.getItem('waifu-display') === 'none') return;
      localStorage.removeItem('waifu-display');
      const waifu = document.getElementById('waifu');
      if (waifu) {
        waifu.classList.remove('waifu-hidden');
        waifu.classList.add('waifu-active');
      }
      const toggle = document.getElementById('waifu-toggle');
      if (toggle) {
        toggle.classList.remove('waifu-toggle-active');
      }
    } catch (e) {
    }
  };

  const applyMobileDefaultHidden = () => {
    if (!isMobileDevice()) return true;
    if (localStorage.getItem('waifu-display') !== 'none') return true;

    const waifu = document.getElementById('waifu');
    const toggle = document.getElementById('waifu-toggle');
    if (!waifu || !toggle) return false;

    waifu.classList.add('waifu-hidden');
    waifu.classList.remove('waifu-active');
    toggle.classList.add('waifu-toggle-active');
    return true;
  };

  const routeAlias = (path) => {
    if (!path) return '';
    if (path === '/') return '首页';
    if (path.startsWith('/article/')) return '文章';
    if (path.startsWith('/admin')) return '后台';
    const map = {
      '/sort': '分类',
      '/sortCollection': '博客',
      '/weiYan': '微言',
      '/jotting': '随笔',
      '/love': '恋爱',
      '/favorite': '百宝箱',
      '/travel': '旅行',
      '/message': '留言',
      '/about': '关于',
      '/user': '用户',
      '/verify': '后台管理'
    };
    return map[path] || path;
  };

  const sayRoute = (path) => {
    const name = routeAlias(path);
    const msg = randomPick([
      `欢迎来到<span>「${name}」</span>～`,
      `我们现在在<span>「${name}」</span>，要一起逛逛吗？`,
      `切换到<span>「${name}」</span>啦！`
    ]);
    waifuSay(msg, 4000);
  };

  const sayIdle = () => {
    const msg = randomPick([
      '你在忙什么呀？我有点无聊～',
      '要不要点点右侧按钮和我互动一下？',
      '记得喝水、活动一下脖子哦。',
      '我一直都在这里陪你～'
    ]);
    waifuSay(msg, 5000);
  };

  const handlers = {
    route_change: (payload) => {
      if (Date.now() < suppressRouteUntil) return;
      const path = safe(payload && payload.path) || safe(payload && payload.to);
      if (!path) return;
      sayRoute(path);
    },
    login_success: (payload) => {
      suppressRouteUntil = Date.now() + 1500;
      ensureWaifuVisible();
      const username = safe(payload && payload.username);
      const msg = username
        ? randomPick([
          `欢迎回来呀，<span>${username}</span>～我等你很久啦！`,
          `登录成功！<span>${username}</span> 今天也要被我好好陪着哦～`,
          `嘿嘿，<span>${username}</span> 来啦来啦～先抱抱再说！`,
          `欢迎你回来，<span>${username}</span>！看到你我就开心～`,
          `<span>${username}</span>！你终于出现啦～快看看我有没有乖乖站好～`
        ])
        : randomPick([
          '登录成功啦～欢迎回家！',
          '好耶！你回来啦，我可想你了～',
          '登录完成！今天也一起加油呀～',
          '欢迎回来～我一直都在这里等你哦。'
        ]);
      waifuSay(msg, 5000);
    },
    regist_success: (payload) => {
      suppressRouteUntil = Date.now() + 1500;
      ensureWaifuVisible();
      const username = safe(payload && payload.username);
      const msg = username
        ? randomPick([
          `注册成功！欢迎你，<span>${username}</span>～以后我就是你的专属小伙伴啦！`,
          `新朋友 <span>${username}</span> 你好呀～先给你一个超大欢迎！`,
          `<span>${username}</span> 加入成功～从今天开始一起变得更开心吧！`,
          `欢迎欢迎～<span>${username}</span>，我会带你把这里逛个遍的！`
        ])
        : randomPick([
          '注册成功！欢迎新朋友～以后常来玩呀！',
          '加入我们啦！我已经准备好当你的向导了～',
          '注册完成～接下来就交给我来陪你啦！'
        ]);
      waifuSay(msg, 6000);
    },
    like_toggle: (payload) => {
      const liked = Boolean(payload && payload.liked);
      const msg = liked
        ? randomPick([
          '哇～你点了赞！我心里咚咚咚地开心起来啦～',
          '谢谢你的喜欢！我已经把这个赞小心翼翼收起来啦。',
          '收到一个赞！我会更努力给你带来好内容的～',
          '好耶！被你认可的感觉真的超棒～'
        ])
        : randomPick([
          '取消点赞也没关系～你愿意来看看我就很开心啦。',
          '哼哼～那我再努力一点点，争取把你的赞哄回来！',
          '没事没事～我会继续加油的，你别走就好～'
        ]);
      waifuSay(msg, 4000);
    },
    comment_submit: () => {
      waifuSay(randomPick([
        '收到你的评论啦～我已经认真记在小本本上了！',
        '评论发送成功～谢谢你愿意和我说说话～',
        '我看到了！你的留言让我超开心的～',
        '叮～评论已送达！我会好好珍惜的。'
      ]), 5000);
    },
    reply_submit: () => {
      waifuSay(randomPick([
        '回复成功～对话继续！我最喜欢热热闹闹的啦～',
        '已经帮你把回复送出去啦！希望对方能感受到你的温柔～',
        '好耶，互动+1！你真的很会聊天诶～',
        '回复已发出～我们一起把气氛变得更好吧！'
      ]), 5000);
    }
  };

  let lastActiveAt = Date.now();
  let nextIdleAt = 0;
  const idleAfterMs = 25000;
  const idleIntervalMs = 30000;

  const markActive = () => {
    lastActiveAt = Date.now();
    nextIdleAt = 0;
  };

  ['mousemove', 'mousedown', 'keydown', 'scroll', 'touchstart'].forEach((evt) => {
    window.addEventListener(evt, markActive, { passive: true });
  });

  setInterval(() => {
    const now = Date.now();
    if (now - lastActiveAt < idleAfterMs) return;
    if (!nextIdleAt) nextIdleAt = now + 2000;
    if (now >= nextIdleAt) {
      sayIdle();
      nextIdleAt = now + idleIntervalMs;
    }
  }, 1000);

  const notifyRoute = () => {
    window.WaifuAssistant.emit('route_change', { path: location.pathname });
  };

  const patchHistory = () => {
    const originalPushState = history.pushState;
    const originalReplaceState = history.replaceState;
    history.pushState = function (...args) {
      const ret = originalPushState.apply(this, args);
      notifyRoute();
      return ret;
    };
    history.replaceState = function (...args) {
      const ret = originalReplaceState.apply(this, args);
      notifyRoute();
      return ret;
    };
    window.addEventListener('popstate', () => notifyRoute());
  };

  window.WaifuAssistant = {
    emit: (event, payload) => {
      try {
        const handler = handlers[event];
        if (handler) handler(payload);
      } catch (e) {
      }
    }
  };

  patchHistory();

  if (!applyMobileDefaultHidden()) {
    const observer = new MutationObserver(() => {
      if (applyMobileDefaultHidden()) observer.disconnect();
    });
    observer.observe(document.documentElement, { childList: true, subtree: true });
  }
}

function registerHorizontalDrag() {
  const tryBind = () => {
    const element = document.getElementById('waifu');
    if (!element) return false;

    let winWidth = window.innerWidth;

    element.addEventListener('mousedown', (event) => {
      if (event.button === 2) return;
      const canvas = document.getElementById('live2d');
      if (event.target !== canvas) return;
      event.preventDefault();

      const rect = element.getBoundingClientRect();
      const offsetX = event.clientX - rect.left;
      element.style.left = rect.left + 'px';
      element.style.right = 'auto';

      document.onmousemove = (moveEvent) => {
        const maxLeft = winWidth - element.offsetWidth;
        let left = moveEvent.clientX - offsetX;
        if (left < 0) left = 0;
        if (left > maxLeft) left = maxLeft;
        element.style.left = left + 'px';
      };
      document.onmouseup = () => {
        document.onmousemove = null;
        document.onmouseup = null;
      };
    });

    window.addEventListener('resize', () => {
      winWidth = window.innerWidth;
    });
    return true;
  };

  if (tryBind()) return;
  const observer = new MutationObserver(() => {
    if (tryBind()) observer.disconnect();
  });
  observer.observe(document.documentElement, { childList: true, subtree: true });
}

function registerMouseClickAnimationTool() {
  const storageKey = 'showMouseAnimation';
  let idx = 0;
  const list = ['富强', '民主', '文明', '和谐', '自由', '平等', '公正', '法治', '爱国', '敬业', '诚信', '友善'];

  const mouseAnimation = (e) => {
    const waifu = document.getElementById('waifu');
    if (waifu && e.target && typeof e.target.closest === 'function' && e.target.closest('#waifu')) return;

    const span = document.createElement('span');
    span.textContent = list[idx];
    idx = (idx + 1) % list.length;
    span.style.zIndex = '2147483647';
    span.style.position = 'absolute';
    span.style.pointerEvents = 'none';
    span.style.fontWeight = 'bold';
    span.style.color = '#ff6651';
    span.style.left = `${e.pageX}px`;
    span.style.top = `${e.pageY - 20}px`;

    document.body.appendChild(span);
    span.animate(
      [
        { transform: 'translateY(0px)', opacity: 1 },
        { transform: 'translateY(-160px)', opacity: 0 }
      ],
      { duration: 1500, easing: 'ease-out' }
    ).onfinish = () => {
      span.remove();
    };
  };

  const enable = () => {
    localStorage.setItem(storageKey, '1');
    document.body.addEventListener('click', mouseAnimation);
  };

  const disable = () => {
    localStorage.setItem(storageKey, '0');
    document.body.removeEventListener('click', mouseAnimation);
  };

  const toggle = () => {
    const enabled = localStorage.getItem(storageKey) === '1';
    if (enabled) {
      disable();
      waifuSay('今天你爱国了吗？', 6000);
    } else {
      enable();
      waifuSay('哈哈，要牢记社会主义核心价值观哦！', 6000);
    }
    const btn = document.getElementById('waifu-tool-mouse');
    if (btn) btn.dataset.active = localStorage.getItem(storageKey) === '1' ? '1' : '0';
  };

  const svgMouseIcon =
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">' +
    '<path d="M498.1 5.6c10.1 7 15.4 19.1 13.5 31.2l-64 416c-1.5 9.7-7.4 18.2-16 23s-18.9 5.4-28 1.6L284 427.7l-68.5 74.1c-8.9 9.7-22.9 12.9-35.2 8.1S160 493.2 160 480l0-83.6c0-4 1.5-7.8 4.2-10.8L331.8 202.8c5.8-6.3 5.6-16-.4-22s-15.7-6.4-22-.7L106 360.8 17.7 316.6C7.1 311.3 .3 300.7 0 288.9s5.9-22.8 16.1-28.7l448-256c10.7-6.1 23.9-5.5 34 1.4z"/>' +
    '</svg>';

  const tryBind = () => {
    const tool = document.getElementById('waifu-tool');
    if (!tool) return false;
    if (document.getElementById('waifu-tool-mouse')) return true;

    const el = document.createElement('span');
    el.id = 'waifu-tool-mouse';
    el.innerHTML = svgMouseIcon;
    el.dataset.active = localStorage.getItem(storageKey) === '1' ? '1' : '0';
    el.addEventListener('click', (event) => {
      event.preventDefault();
      event.stopPropagation();
      toggle();
    });
    tool.insertAdjacentElement('beforeend', el);

    if (localStorage.getItem(storageKey) === '1') {
      enable();
    } else if (localStorage.getItem(storageKey) !== '0') {
      disable();
    }
    return true;
  };

  if (tryBind()) return;
  const observer = new MutationObserver(() => {
    if (tryBind()) observer.disconnect();
  });
  observer.observe(document.documentElement, { childList: true, subtree: true });
}

function registerCanvasClickRegions() {
  const randomPick = (arr) => arr[Math.floor(Math.random() * arr.length)];

  const isWithinHitBox = (xr, yr) => {
    if (xr < 0.12 || xr > 0.88) return false;
    if (yr < 0.05 || yr > 0.95) return false;
    if (yr < 0.12 && (xr < 0.30 || xr > 0.70)) return false;
    if (yr > 0.88 && (xr < 0.22 || xr > 0.78)) return false;
    return true;
  };

  const tryBind = () => {
    const canvas = document.getElementById('live2d');
    if (!canvas) return false;
    if (canvas.dataset.regionClickBound === '1') return true;
    canvas.dataset.regionClickBound = '1';

    canvas.addEventListener('click', (e) => {
      e.stopPropagation();
      const rect = canvas.getBoundingClientRect();
      const x = e.clientX - rect.left;
      const y = e.clientY - rect.top;
      const xr = rect.width ? (x / rect.width) : 0;
      const yr = rect.height ? (y / rect.height) : 0;

      if (!isWithinHitBox(xr, yr)) return;

      let msg;
      if (yr < 0.33) {
        msg = randomPick([
          '呀～是摸摸头吗？那我今天就更乖一点点！',
          '轻轻摸就好哦～再用力我会害羞的！',
          '嘿嘿，被你摸头了，我的好心情++',
          '摸头奖励：送你一份小小的元气～',
          '头发会乱的啦～不过你摸我我还是很开心～'
        ]);
      } else if (yr < 0.66) {
        if (xr < 0.5) {
          msg = randomPick([
            '咿呀～这边有点痒痒的！',
            '你在戳我嘛？那我也要戳回去～',
            '轻一点点啦～我会笑出声的！',
          ]);
        } else {
          msg = randomPick([
            '嗯？怎么啦～我在听哦，你说你说～',
            '别担心，有我在呢～慢慢来就好。',
            '要不要和我聊聊天？我可以陪你一会儿～',
            '你喊我了吗？我立刻就到～'
          ]);
        }
      } else {
        msg = randomPick([
          '喂喂～那里不可以啦！我会脸红的…',
          '呀！坏蛋～再这我可要生气气了！',
          '轻点啦…我真的会害羞的！',
        ]);
      }
      waifuSay(msg, 4000);
    });

    return true;
  };

  if (tryBind()) return;
  const observer = new MutationObserver(() => {
    if (tryBind()) observer.disconnect();
  });
  observer.observe(document.documentElement, { childList: true, subtree: true });
}

(async () => {
  // If you are concerned about display issues on mobile devices, you can use screen.width to determine whether to load
  // 如果担心手机上显示效果不佳，可以根据屏幕宽度来判断是否加载
  // if (screen.width < 768) return;

  if (isMobileDevice()) {
    const waifu = document.getElementById('waifu');
    if (waifu) waifu.remove();
    const toggle = document.getElementById('waifu-toggle');
    if (toggle) toggle.remove();
    return;
  }

  // Avoid cross-origin issues with image resources
  // 避免图片资源跨域问题
  const OriginalImage = window.Image;
  window.Image = function(...args) {
    const img = new OriginalImage(...args);
    img.crossOrigin = "anonymous";
    return img;
  };
  window.Image.prototype = OriginalImage.prototype;
  // Load waifu.css and waifu-tips.js
  // 加载 waifu.css 和 waifu-tips.js
  await Promise.all([
    loadExternalResource(live2d_path + 'waifu.css', 'css'),
    loadExternalResource(live2d_path + 'waifu-tips.js', 'js')
  ]);

  try {
    localStorage.removeItem('waifu-display');
  } catch (e) {
  }
  // For detailed usage of configuration options, see README.en.md
  // 配置选项的具体用法见 README.md
  initWidget({
    waifuPath: live2d_path + 'waifu-tips.json',
    cdnPath: '/live2d-api/',
    cubism2Path: live2d_path + 'live2d.min.js',
    cubism5Path: 'https://cubism.live2d.com/sdk-web/cubismcore/live2dcubismcore.min.js',
    tools: ['hitokoto', 'switch-model', 'switch-texture', 'quit'],
    logLevel: 'warn',
    drag: false,
  });
  setTimeout(() => {
    const waifu = document.getElementById('waifu');
    if (waifu) {
      waifu.classList.remove('waifu-hidden');
      waifu.classList.add('waifu-active');
    }
    const toggle = document.getElementById('waifu-toggle');
    if (toggle) {
      toggle.classList.remove('waifu-toggle-active');
    }
  }, 0);

  registerWaifuAssistant();
  registerHorizontalDrag();
  registerMouseClickAnimationTool();
  registerCanvasClickRegions();
})();

console.log(`\n%cLive2D%cWidget%c\n`, 'padding: 8px; background: #cd3e45; font-weight: bold; font-size: large; color: white;', 'padding: 8px; background: #ff5450; font-size: large; color: #eee;', '');

/*
く__,.ヘヽ.        /  ,ー､ 〉
         ＼ ', !-─‐-i  /  /´
         ／｀ｰ'       L/／｀ヽ､
       /   ／,   /|   ,   ,       ',
     ｲ   / /-‐/  ｉ  L_ ﾊ ヽ!   i
      ﾚ ﾍ 7ｲ｀ﾄ   ﾚ'ｧ-ﾄ､!ハ|   |
        !,/7 '0'     ´0iソ|    |
        |.从"    _     ,,,, / |./    |
        ﾚ'| i＞.､,,__  _,.イ /   .i   |
          ﾚ'| | / k_７_/ﾚ'ヽ,  ﾊ.  |
            | |/i 〈|/   i  ,.ﾍ |  i  |
           .|/ /  ｉ：    ﾍ!    ＼  |
            kヽ>､ﾊ    _,.ﾍ､    /､!
            !'〈//｀Ｔ´', ＼ ｀'7'ｰr'
            ﾚ'ヽL__|___i,___,ンﾚ|ノ
                ﾄ-,/  |___./
                'ｰ'    !_,.:
*/
