/*
 * Live2D Widget
 * https://github.com/stevenjoezhang/live2d-widget
 */


import constant from "./constant";


// 注意：live2d_path 参数应使用绝对路径
const live2d_path = constant.live2d_path;

// live2d.min.js 的加载 Promise：用于实现“看板娘 UI 先出现，模型后加载”
// - 页面初始化时立即插入看板娘 DOM
// - 只有在调用 loadModel/loadRandModel 时才等待脚本就绪
let live2dLibReady = Promise.resolve();

function loadExternalResourceWithFallback(urls, type) {
  const list = (Array.isArray(urls) ? urls : [urls]).filter(Boolean);
  return list.reduce((p, url) => {
    return p.catch(() => loadExternalResource(url, type));
  }, Promise.reject());
}

// 加载 waifu.css live2d.min.js
if (screen.width > 768) {
  const widgetBaseCandidates = [
    live2d_path,
    "https://fastly.jsdelivr.net/gh/stevenjoezhang/live2d-widget@latest/",
    "https://gcore.jsdelivr.net/gh/stevenjoezhang/live2d-widget@latest/",
    "https://unpkg.com/live2d-widget@latest/"
  ].filter(Boolean).map(p => (p.endsWith("/") ? p : p + "/"));

  const waifuCssUrls = widgetBaseCandidates.map(base => base + "waifu.css");
  const live2dJsUrls = widgetBaseCandidates.map(base => base + "live2d.min.js");

  // CSS 不阻塞：失败也不影响主流程（最多样式缺失）
  loadExternalResourceWithFallback(waifuCssUrls, "css").catch(() => {
  });
  // JS 异步加载：后续在 loadModel/loadRandModel 内 await
  live2dLibReady = loadExternalResourceWithFallback(live2dJsUrls, "js").catch(err => {
    console.error(err);
  });
  // 先渲染看板娘 UI（避免等待模型加载导致的“空白观感”）
  initWidget({
    waifuPath: constant.baseURL + constant.waifuPath,
    cdnPath: constant.cdnPath
  });
}

// 封装异步加载资源的方法（动态插入 link/script）
function loadExternalResource(url, type) {
  return new Promise((resolve, reject) => {
    let tag;

    if (type === "css") {
      tag = document.createElement("link");
      tag.rel = "stylesheet";
      tag.href = url;
    } else if (type === "js") {
      tag = document.createElement("script");
      tag.src = url;
    }

    if (tag) {
      tag.onload = () => resolve(url);
      tag.onerror = () => reject(url);
      document.head.appendChild(tag);
    }
  });
}

// 初始化看板娘入口：插入 toggle 按钮，并决定是否立即加载面板
function initWidget(config) {
  document.body.insertAdjacentHTML("beforeend", `<div id="waifu-toggle">
			<span>看板娘</span>
		</div>`);
  const toggle = document.getElementById("waifu-toggle");
  toggle.addEventListener("click", () => {
    toggle.classList.remove("waifu-toggle-active");
    if (toggle.getAttribute("first-time")) {
      loadWidget(config);
      toggle.removeAttribute("first-time");
    } else {
      localStorage.removeItem("waifu-display");
      document.getElementById("waifu").style.display = "";
      setTimeout(() => {
        document.getElementById("waifu").style.bottom = 0;
      }, 0);
    }
  });
  if (localStorage.getItem("waifu-display") && Date.now() - localStorage.getItem("waifu-display") <= 86400000) {
    toggle.setAttribute("first-time", true);
    setTimeout(() => {
      toggle.classList.add("waifu-toggle-active");
    }, 0);
  } else {
    loadWidget(config);
  }
}

// 加载看板娘面板（DOM + 交互 + 文案 + 模型）
function loadWidget(config) {
  // 配置路径
  let {waifuPath, cdnPath} = config;

  // CDN 备选列表：用于网络波动时自动挑选可用源（避免贴图加载失败导致 live2d 崩溃）
  const defaultCdnFallbacks = [
    "https://fastly.jsdelivr.net/gh/fghrsh/live2d_api/",
    "https://gcore.jsdelivr.net/gh/fghrsh/live2d_api/",
    "https://cdn.jsdelivr.net/gh/fghrsh/live2d_api/"
  ];
  const cdnPathCandidates = [...new Set((Array.isArray(cdnPath) ? cdnPath : [cdnPath, ...defaultCdnFallbacks])
    .filter(Boolean)
    .map(p => (p.endsWith("/") ? p : p + "/")))];
  cdnPath = cdnPathCandidates[0];
  let modelList, idx = 0;

  // 通用超时封装：用于 fetch / 资源探测
  function withTimeout(promise, ms) {
    return Promise.race([
      promise,
      new Promise((_, reject) => setTimeout(() => reject(new Error("timeout")), ms))
    ]);
  }

  // 纹理探测：通过 Image 预加载来验证贴图是否能拉取
  function testImage(url, ms = 8000) {
    return withTimeout(new Promise(resolve => {
      const img = new Image();
      img.onload = () => resolve(true);
      img.onerror = () => resolve(false);
      img.src = url + (url.includes("?") ? "&" : "?") + "_=" + Date.now();
    }), ms);
  }

  // 兼容不同模型资源目录结构：
  // 1) /live2d-api/model/<target>/index.json
  // 2) /live2d-api/<target>/index.json
  async function fetchModelIndexJson(base, target) {
    const candidates = [
      {prefix: "model/", url: `${base}model/${target}/index.json`},
      {prefix: "", url: `${base}${target}/index.json`}
    ];
    for (const item of candidates) {
      try {
        const res = await withTimeout(fetch(item.url, {cache: "no-store"}), 8000);
        if (!res.ok) continue;
        const json = await res.json();
        return {json, prefix: item.prefix};
      } catch (e) {
      }
    }
    return null;
  }

  function buildModelAssetUrl(base, prefix, target, relativePath) {
    return `${base}${prefix}${target}/${relativePath}`;
  }

  // 在多个 CDN 候选中选择一个“能获取 index.json 且能加载纹理”的源
  async function resolveCdnPath(candidates, target) {
    for (const base of candidates) {
      try {
        const index = await fetchModelIndexJson(base, target);
        if (!index) continue;
        const json = index.json;
        const textures = (json && Array.isArray(json.textures)) ? json.textures : [];
        if (textures.length === 0) return base;
        const textureUrl = buildModelAssetUrl(base, index.prefix, target, textures[0]);
        const ok = await testImage(textureUrl, 8000);
        if (ok) return base;
      } catch (e) {
      }
    }
    return null;
  }

  // 判断某个模型皮肤是否可加载（index.json + 第一张纹理可用）
  async function canLoadModel(target) {
    try {
      const index = await fetchModelIndexJson(cdnPath, target);
      if (!index) return false;
      const json = index.json;
      const textures = (json && Array.isArray(json.textures)) ? json.textures : [];
      if (textures.length === 0) return true;
      const textureUrl = buildModelAssetUrl(cdnPath, index.prefix, target, textures[0]);
      return await testImage(textureUrl, 8000);
    } catch (e) {
      return false;
    }
  }
  

  // CDN 就绪：启动时先用一个模型做探测，最终确定 cdnPath
  const cdnReady = (async () => {
    const testTarget = "HyperdimensionNeptunia/blanc_swimwear";
    const resolved = await resolveCdnPath(cdnPathCandidates, testTarget);
    if (resolved) cdnPath = resolved;
  })();

  // 插入看板娘 DOM（tips + canvas + 工具栏）
  localStorage.removeItem("waifu-display");
  localStorage.removeItem("waifu-text");
  document.body.insertAdjacentHTML("beforeend", `<div id="waifu">
			<div id="waifu-tips"></div>
			<canvas id="live2d" width="800" height="800"></canvas>
      <!-- 工具 -->
			<div id="waifu-tool">
				<span class="fa fa-lg fa-comment"></span>
				<span class="fa fa-lg fa-street-view"></span>
				<span class="fa fa-lg fa-mouse-pointer"></span>
				<span class="fa fa-lg fa-times"></span>
			</div>
		</div>`);

  (function applyFallbackStyles() {
    const waifu = document.getElementById("waifu");
    const toggle = document.getElementById("waifu-toggle");
    if (waifu) {
      const style = window.getComputedStyle(waifu);
      if (!style || style.position === "static") {
        waifu.style.position = "fixed";
        waifu.style.right = "0";
        waifu.style.bottom = "-500px";
        waifu.style.zIndex = "999";
      }
    }
    const tool = document.getElementById("waifu-tool");
    if (tool) tool.style.pointerEvents = "auto";
    const tips = document.getElementById("waifu-tips");
    if (tips) tips.style.pointerEvents = "none";
    const canvas = document.getElementById("live2d");
    if (canvas) canvas.style.pointerEvents = "auto";
    if (toggle) {
      const style = window.getComputedStyle(toggle);
      if (!style || style.position === "static") {
        toggle.style.position = "fixed";
        toggle.style.left = "0";
        toggle.style.bottom = "0";
        toggle.style.zIndex = "998";
        toggle.style.cursor = "pointer";
      }
    }
  })();

  const savedPositionRaw = localStorage.getItem("waifu-position");
  setTimeout(() => {
    const el = document.getElementById("waifu");
    if (!savedPositionRaw) el.style.bottom = 0;
  }, 0);

  // 检测用户活动状态：用户空闲时随机弹出 messageArray 中的文案
  let userAction = false,
    userActionTimer,
    messageTimer,
    messageArray = [
      "我是一个特别固执的人，我从来不会在意别人跟我说什么，让我去做，让我去怎么做，我不管。如果，你也可以像我一样，那我觉得，这件事情，太酷辣!!!",
      "我厉害，你给我大拇哥！",
      "那些说我们的网站土的人，说抄袭的人，说我们文章拉的人，说我吃饱了撑的人，你给我大拇哥！",
      "好久不见，日子过得好快呢……",
      "嘤嘤嘤～",
      "嗨～快来逗我玩吧！",
      "退、退、退",
      "很喜欢上班，有种上坟的感觉。",
      "很喜欢放假，有种刑满释放的感觉。",
      "很喜欢看评论，有一种批阅奏折的感觉。",
      "很喜欢发工资，有一种领低保的感觉。",
      "记得把我加入 Adblock 白名单哦！"
    ];

  // 初始化拖拽 + 点击模型互动（按画布区域分区：头/身/脚）
  (function initPositionAndInteraction() {
    const waifu = document.getElementById("waifu");
    const canvas = document.getElementById("live2d");

    // 支持拖拽并记忆位置（localStorage: waifu-position）
    if (savedPositionRaw) {
      try {
        const pos = JSON.parse(savedPositionRaw);
        if (pos && typeof pos.left === "number" && typeof pos.top === "number") {
          waifu.style.left = `${pos.left}px`;
          waifu.style.top = `${pos.top}px`;
          waifu.style.right = "auto";
          waifu.style.bottom = "auto";
        }
      } catch (e) {
      }
    }

    let dragging = false;
    let startX = 0;
    let startY = 0;
    let startLeft = 0;
    let startTop = 0;

    function beginDrag(e) {
      if (e.button !== 0) return;
      if (e.target && e.target.closest("#waifu-tool")) return;
      dragging = true;
      const rect = waifu.getBoundingClientRect();
      startX = e.clientX;
      startY = e.clientY;
      startLeft = rect.left;
      startTop = rect.top;
      waifu.style.right = "auto";
      waifu.style.bottom = "auto";
      waifu.style.left = `${startLeft}px`;
      waifu.style.top = `${startTop}px`;
      e.preventDefault();
    }

    function moveDrag(e) {
      if (!dragging) return;
      const left = startLeft + (e.clientX - startX);
      const top = startTop + (e.clientY - startY);
      waifu.style.left = `${left}px`;
      waifu.style.top = `${top}px`;
    }

    function endDrag() {
      if (!dragging) return;
      dragging = false;
      const rect = waifu.getBoundingClientRect();
      localStorage.setItem("waifu-position", JSON.stringify({left: Math.round(rect.left), top: Math.round(rect.top)}));
    }

    waifu.addEventListener("mousedown", beginDrag);
    document.addEventListener("mousemove", moveDrag);
    document.addEventListener("mouseup", endDrag);

    // 画布点击分区互动：不依赖 Live2D 的 hitArea，任何模型都可用
    if (canvas) {
      canvas.addEventListener("click", e => {
        e.stopPropagation();
        const rect = canvas.getBoundingClientRect();
        const x = e.clientX - rect.left;
        const y = e.clientY - rect.top;
        const xr = rect.width ? (x / rect.width) : 0;
        const yr = rect.height ? (y / rect.height) : 0;

        if (yr < 0.33) {
          showMessage(["不要摸我的头啦～", "头发会乱的！", "嘿嘿，被摸头了"], 4000, 10);
        } else if (yr < 0.66) {
          if (xr < 0.5) showMessage(["这里有点痒…", "你在戳我吗？"], 4000, 10);
          else showMessage(["嗯？怎么啦？", "我在听哦"], 4000, 10);
        } else {
          showMessage(["别挠啦！", "咳咳…那里不行！"], 4000, 10);
        }
      });
    }
  })();
  window.addEventListener("mousemove", () => userAction = true);
  window.addEventListener("keydown", () => userAction = true);
  setInterval(() => {
    if (userAction) {
      userAction = false;
      clearInterval(userActionTimer);
      userActionTimer = null;
    } else if (!userActionTimer) {
      userActionTimer = setInterval(() => {
        showMessage(randomSelection(messageArray), 6000, 9);
      }, 20000);
    }
  }, 1000);

  // 工具栏/彩蛋监听器
  (function registerEventListener() {
    document.querySelector("#waifu-tool .fa-comment").addEventListener("click", e => {
      e.stopPropagation();
      showHitokoto();
    });
    document.querySelector("#waifu-tool .fa-street-view").addEventListener("click", e => {
      e.stopPropagation();
      loadRandModel();
    });
    document.querySelector("#waifu-tool .fa-mouse-pointer").addEventListener("click", e => {
      e.stopPropagation();
      changeMouseAnimation();
    });
    document.querySelector("#waifu-tool .fa-times").addEventListener("click", e => {
      e.stopPropagation();
      localStorage.setItem("waifu-display", Date.now());
      showMessage("愿你有一天能与重要的人重逢。", 2000, 11);
      document.getElementById("waifu").style.bottom = "-500px";
      setTimeout(() => {
        document.getElementById("waifu").style.display = "none";
        document.getElementById("waifu-toggle").classList.add("waifu-toggle-active");
      }, 3000);
    });

    const devtools = () => {
    };
    console.log("%c", devtools);
    devtools.toString = () => {
      showMessage("哈哈，你打开了控制台，是想要看看我的小秘密吗？", 6000, 9);
    };
    window.addEventListener("copy", () => {
      showMessage("你都复制了些什么呀，转载要记得加上出处哦！", 6000, 9);
    });
    window.addEventListener("visibilitychange", () => {
      if (!document.hidden) showMessage("哇，你终于回来了～", 6000, 9);
    });

    localStorage.setItem("showMouseAnimation", "1");
    document.querySelector("body").addEventListener("click", mouseAnimation);
  })();

  // 欢迎页文案（根据时间/来源 referrer 生成）
  (function welcomeMessage() {
    let text;
    if (location.pathname === "/") { // 如果是主页
      const now = new Date().getHours();
      if (now > 5 && now <= 7) text = "早上好！一日之计在于晨，美好的一天就要开始了。";
      else if (now > 7 && now <= 11) text = "上午好！工作顺利嘛，不要久坐，多起来走动走动哦！";
      else if (now > 11 && now <= 13) text = "中午了，工作了一个上午，现在是午餐时间！";
      else if (now > 13 && now <= 17) text = "午后很容易犯困呢，今天的运动目标完成了吗？";
      else if (now > 17 && now <= 19) text = "傍晚了！窗外夕阳的景色很美丽呢，最美不过夕阳红～";
      else if (now > 19 && now <= 21) text = "晚上好，今天过得怎么样？";
      else if (now > 21 && now <= 23) text = ["已经这么晚了呀，早点休息吧，晚安～", "深夜时要爱护眼睛呀！"];
      else text = "你是夜猫子呀？这么晚还不睡觉，明天起的来嘛？";
    } else if (document.referrer !== "") {
      const referrer = new URL(document.referrer),
        domain = referrer.hostname.split(".")[1];
      if (location.hostname === referrer.hostname) text = `欢迎阅读<span>「${document.title.split(" - ")[0]}」</span>`;
      else if (domain === "baidu") text = `Hello！来自 百度搜索 的朋友<br>你是搜索 <span>${referrer.search.split("&wd=")[1].split("&")[0]}</span> 找到的我吗？`;
      else if (domain === "so") text = `Hello！来自 360搜索 的朋友<br>你是搜索 <span>${referrer.search.split("&q=")[1].split("&")[0]}</span> 找到的我吗？`;
      else if (domain === "google") text = `Hello！来自 谷歌搜索 的朋友<br>欢迎阅读<span>「${document.title.split(" - ")[0]}」</span>`;
      else text = `Hello！来自 <span>${referrer.hostname}</span> 的朋友`;
    } else {
      text = `欢迎阅读<span>「${document.title.split(" - ")[0]}」</span>`;
    }
    showMessage(text, 7000, 8);
  })();

  // 初始化模型：
  // 1) 读取/写入 modelId
  // 2) 触发模型加载（异步，且会等待 live2d.min.js 脚本就绪）
  // 3) 拉取 waifu tips 规则（mouseover/click/seasons）并注册事件
  (function initModel() {
    let modelId = localStorage.getItem("modelId");
    if (modelId === null) {
      // 首次访问加载 指定模型 的 指定材质
      modelId = 5; // 模型 ID
    }
    loadModel(modelId);
    fetch(waifuPath)
      .then(response => response.json())
      .then(result => {
        const mouseoverList = (result && Array.isArray(result.mouseover)) ? result.mouseover : [];
        const clickList = (result && Array.isArray(result.click)) ? result.click : [];
        const seasonsList = (result && Array.isArray(result.seasons)) ? result.seasons : [];
        window.addEventListener("mouseover", event => {
          for (let {selector, text} of mouseoverList) {
            if (!event.target.matches(selector)) continue;
            text = randomSelection(text);
            text = text.replace("{text}", event.target.innerText);
            showMessage(text, 4000, 8);
            return;
          }
        });
        window.addEventListener("click", event => {
          for (let {selector, text} of clickList) {
            if (!event.target.matches(selector)) continue;
            text = randomSelection(text);
            text = text.replace("{text}", event.target.innerText);
            showMessage(text, 4000, 8);
            return;
          }
        });
        seasonsList.forEach(({date, text}) => {
          const now = new Date(),
            after = date.split("-")[0],
            before = date.split("-")[1] || after;
          if ((after.split("/")[0] <= now.getMonth() + 1 && now.getMonth() + 1 <= before.split("/")[0]) && (after.split("/")[1] <= now.getDate() && now.getDate() <= before.split("/")[1])) {
            text = randomSelection(text);
            text = text.replace("{year}", now.getFullYear());
            messageArray.push(text);
          }
        });
      })
      .catch(err => {
        console.error(err);
      });
  })();

  // 模型集合（cdnPath/model_list.json）
  async function loadModelList() {
    await cdnReady;
    const candidates = [
      `${cdnPath}model_list.json`,
      `${cdnPath}model/model_list.json`
    ];
    if (typeof cdnPath === "string" && cdnPath.startsWith("/")) {
      candidates.push("/model_list.json");
    }
    let response = null;
    for (const url of candidates) {
      try {
        const res = await fetch(url, {cache: "no-store"});
        if (!res.ok) continue;
        response = res;
        break;
      } catch (e) {
      }
    }
    if (!response) throw new Error("model_list.json not found");
    modelList = await response.json();
  }

  // 从某个 modelId 的皮肤列表中挑选一个“可用皮肤”（带重试）
  async function pickAvailableTarget(modelId, maxTries = 6) {
    if (!modelList) await loadModelList();
    const list = (modelList && modelList.models && modelList.models[modelId]) ? modelList.models[modelId] : [];
    const candidates = Array.isArray(list) ? [...list] : [];
    for (let i = candidates.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [candidates[i], candidates[j]] = [candidates[j], candidates[i]];
    }
    const tries = Math.min(maxTries, candidates.length);
    for (let i = 0; i < tries; i++) {
      const target = candidates[i];
      const ok = await canLoadModel(target);
      if (ok) return target;
    }
    return candidates[0] || null;
  }

  // 载入模型：默认加载时也会随机挑选一套衣服（从 model_list 中选择）
  // 注意：会等待 live2dLibReady，确保 loadlive2d 可用
  async function loadModel(modelId, message) {
    await cdnReady;
    await live2dLibReady;
    localStorage.setItem("modelId", modelId);
    showMessage(message, 4000, 10);
    if (!modelList) await loadModelList();

    let target = null;
    const lastTarget = localStorage.getItem("waifu-target");
    if (lastTarget) {
      const ok = await canLoadModel(lastTarget);
      if (ok) target = lastTarget;
    }
    if (!target) {
      target = await pickAvailableTarget(modelId);
    }
    if (!target) {
      showMessage("模型资源加载失败，请检查网络或更换CDN。", 6000, 9);
      return;
    }
    if (typeof loadlive2d !== "function") {
      showMessage("模型加载组件未就绪，请稍后再试。", 6000, 9);
      return;
    }
    showMessage("模型加载中...", 3000, 8);
    try {
      const index = await fetchModelIndexJson(cdnPath, target);
      if (!index) {
        showMessage("模型资源加载失败，请检查本地目录结构或更换CDN。", 6000, 9);
        return;
      }
      const indexUrl = `${cdnPath}${index.prefix}${target}/index.json`;
      loadlive2d("live2d", indexUrl);
      localStorage.setItem("waifu-target", target);
    } catch (e) {
      console.error(e);
    }
  }

  // 换肤：随机挑选同 modelId 下的另一套衣服
  async function loadRandModel() {
    await cdnReady;
    await live2dLibReady;
    const modelId = localStorage.getItem("modelId");
    if (!modelList) await loadModelList();
    const target = await pickAvailableTarget(modelId);
    if (!target) {
      showMessage("模型资源加载失败，请检查网络或更换CDN。", 6000, 9);
      return;
    }
    if (typeof loadlive2d !== "function") {
      showMessage("模型加载组件未就绪，请稍后再试。", 6000, 9);
      return;
    }
    showMessage("模型加载中...", 3000, 8);
    try {
      const index = await fetchModelIndexJson(cdnPath, target);
      if (!index) {
        showMessage("模型资源加载失败，请检查本地目录结构或更换CDN。", 6000, 9);
        return;
      }
      const indexUrl = `${cdnPath}${index.prefix}${target}/index.json`;
      loadlive2d("live2d", indexUrl);
      localStorage.setItem("waifu-target", target);
    } catch (e) {
      console.error(e);
    }
    showMessage("我的新衣服好看嘛？", 4000, 10);
  }

  // 换人：切换 modelId（不同人物）
  async function loadOtherModel() {
    let modelId = localStorage.getItem("modelId");
    if (!modelList) await loadModelList();
    const index = (++modelId >= modelList.models.length) ? 0 : modelId;
    loadModel(index, modelList.messages[index]);
  }

  // 转换鼠标动画：开关点击飘字特效（社会主义核心价值观）
  function changeMouseAnimation() {
    if (localStorage.getItem("showMouseAnimation") === "0") {
      localStorage.setItem("showMouseAnimation", "1");
      document.querySelector("body").addEventListener("click", mouseAnimation);
      showMessage("哈哈，要牢记社会主义核心价值观哦！", 6000, 9);
    } else {
      localStorage.setItem("showMouseAnimation", "0");
      document.querySelector("body").removeEventListener("click", mouseAnimation);
      showMessage("今天你爱国了吗？", 6000, 9);
    }
  }

  // 鼠标动画：点击时飘字
  function mouseAnimation(e) {
    let list = new Array("富强", "民主", "文明", "和谐", "自由", "平等", "公正", "法治", "爱国", "敬业", "诚信", "友善");
    let span = $("<span>").text(list[idx]);
    idx = (idx + 1) % list.length;
    let x = e.pageX, y = e.pageY;
    span.css({
      "z-index": 1000,
      "top": y - 20,
      "left": x,
      "position": "absolute",
      "pointer-events": "none",
      "font-weight": "bold",
      "color": "#ff6651"
    });
    $("body").append(span);
    span.animate({"top": y - 180, "opacity": 0}, 1500, function () {
      span.remove();
    });
  }

  // 随机选择：如果传入数组则随机返回其中一个，否则直接返回
  function randomSelection(obj) {
    return Array.isArray(obj) ? obj[Math.floor(Math.random() * obj.length)] : obj;
  }

  // 随机词：请求一言（hitokoto）
  function showHitokoto() {
    // 增加 hitokoto.cn 的 API
    fetch(constant.hitokoto)
      .then(response => response.json())
      .then(result => {
        const text = `这句一言来自 <span>「${result.from}」</span>，是 <span>${result.creator}</span> 在 hitokoto.cn 投稿的。`;
        showMessage(result.hitokoto, 6000, 9);
        setTimeout(() => {
          showMessage(text, 4000, 9);
        }, 6000);
      });
  }

  // 显示消息：写入 tips 区域，带优先级控制与自动消失
  function showMessage(text, timeout, priority) {
    if (!text || (localStorage.getItem("waifu-text") && localStorage.getItem("waifu-text") > priority)) return;
    if (messageTimer) {
      clearTimeout(messageTimer);
      messageTimer = null;
    }
    text = randomSelection(text);
    localStorage.setItem("waifu-text", priority);
    const tips = document.getElementById("waifu-tips");
    tips.innerHTML = text;
    tips.classList.add("waifu-tips-active");
    messageTimer = setTimeout(() => {
      localStorage.removeItem("waifu-text");
      tips.classList.remove("waifu-tips-active");
    }, timeout);
  }
}
