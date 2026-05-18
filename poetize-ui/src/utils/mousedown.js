export default function () {
  // 动画效果
  var canvasEl = document.querySelector("#mousedown");
  if (!canvasEl) {
    return
  }

  var ctx = canvasEl.getContext("2d", {willReadFrequently: true})
  var numberOfParticules = 30
  var pointerX = 0
  var pointerY = 0
  var tap = "mousedown"
  var colors = ["#FF1461", "#18FF92", "#5A87FF", "#FBF38C"]
  var particles = []
  var lastTime = 0

  var setCanvasSize = debounce(function () {
    canvasEl.width = 2 * window.innerWidth
    canvasEl.height = 2 * window.innerHeight
    canvasEl.style.width = window.innerWidth + "px"
    canvasEl.style.height = window.innerHeight + "px"
    ctx.setTransform(2, 0, 0, 2, 0, 0)
  }, 500)

  document.addEventListener(tap, function (e) {
    if ("sidebar" === e.target.id || "toggle-sidebar" === e.target.id || "A" === e.target.nodeName || "IMG" === e.target.nodeName) {
      return
    }
    updateCoords(e)
    spawnParticles(pointerX, pointerY)
  }, !1)

  setCanvasSize()
  window.addEventListener("resize", setCanvasSize, !1)
  requestAnimationFrame(loop)

  function updateCoords(e) {
    var clientX = e.clientX
    var clientY = e.clientY
    if ((clientX === undefined || clientY === undefined) && e.touches && e.touches.length) {
      clientX = e.touches[0].clientX
      clientY = e.touches[0].clientY
    }
    pointerX = clientX - canvasEl.getBoundingClientRect().left
    pointerY = clientY - canvasEl.getBoundingClientRect().top
  }

  function random(min, max) {
    return min + Math.random() * (max - min)
  }

  function spawnParticles(x, y) {
    for (var i = 0; i < numberOfParticules; i++) {
      var angle = random(0, Math.PI * 2)
      var speed = random(180, 520)
      particles.push({
        x: x,
        y: y,
        vx: Math.cos(angle) * speed,
        vy: Math.sin(angle) * speed,
        g: random(520, 860),
        r: random(4, 10),
        color: colors[Math.floor(Math.random() * colors.length)],
        life: random(0.7, 1.2),
        maxLife: 0
      })
      particles[particles.length - 1].maxLife = particles[particles.length - 1].life
    }
  }

  function loop(ts) {
    if (!lastTime) {
      lastTime = ts
    }
    var dt = (ts - lastTime) / 1000
    if (dt > 0.05) {
      dt = 0.05
    }
    lastTime = ts

    ctx.clearRect(0, 0, canvasEl.width, canvasEl.height)
    for (var i = particles.length - 1; i >= 0; i--) {
      var p = particles[i]
      p.vy += p.g * dt
      p.x += p.vx * dt
      p.y += p.vy * dt
      p.life -= dt

      if (p.life <= 0) {
        particles.splice(i, 1)
        continue
      }

      var alpha = p.life / p.maxLife
      ctx.globalAlpha = alpha
      ctx.beginPath()
      ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2, true)
      ctx.fillStyle = p.color
      ctx.fill()
    }
    ctx.globalAlpha = 1

    requestAnimationFrame(loop)
  }

  function debounce(fn, delay) {
    var timer
    return function () {
      var context = this
      var args = arguments
      clearTimeout(timer)
      timer = setTimeout(function () {
        fn.apply(context, args)
      }, delay)
    }
  }
}
