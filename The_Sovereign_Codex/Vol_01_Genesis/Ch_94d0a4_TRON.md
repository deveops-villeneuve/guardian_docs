---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_94d0a4_TRON"
original_path: "Project_Documentations/14_Genesis/Design_Systems/TRON.md"
migration_date: "2026-01-31"
---

# Tron

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Design_Systems/TRON.md`*

---

# 🌐 Tron Legacy UI - Design System

> Tron Legacy Grid Design System para Guardian Agent

**Inspiração**: Tron Legacy (2010) - The Grid

---

## 🎨 Paleta de Cores

### Tron Classic (Cyan/Blue)
```css
:root {
  /* Primary: Tron Cyan */
  --primary-color: #00d4ff;       /* Neon Cyan */
  --secondary-color: #0088cc;     /* Deep Cyan */
  --tertiary-color: #ff6600;      /* Clu Orange */
  --accent-color: #ffffff;        /* Pure White */

  /* Background: The Grid */
  --background-color: #0a0a0f;
  --surface-color: #12121a;
  --grid-color: rgba(0, 212, 255, 0.1);

  /* Glow */
  --glow-color: rgba(0, 212, 255, 0.8);
  --glow-strong: 0 0 20px var(--glow-color);
  --glow-soft: 0 0 10px var(--glow-color);
}
```

### Tier Color Variants
```css
/* Demo Tier - Sam Flynn Blue */
.tier-demo {
  --primary-color: #00d4ff;
  --glow-color: rgba(0, 212, 255, 0.8);
}

/* Pro Tier - Quorra White */
.tier-pro {
  --primary-color: #ffffff;
  --glow-color: rgba(255, 255, 255, 0.6);
}

/* Premium Tier - Tron Blue */
.tier-premium {
  --primary-color: #6dd5ed;
  --glow-color: rgba(109, 213, 237, 0.8);
}

/* Enterprise Tier - Gold Circuit */
.tier-enterprise {
  --primary-color: #f7d046;
  --glow-color: rgba(247, 208, 70, 0.8);
}

/* Admin Tier - Clu Orange */
.tier-admin {
  --primary-color: #ff6600;
  --glow-color: rgba(255, 102, 0, 0.8);
}
```

---

## 🔤 Typography

### Font Stack
```css
@import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@400;500;700;900&family=Rajdhani:wght@300;400;500;600;700&display=swap');

:root {
  /* Primary: Futuristic */
  --font-display: 'Orbitron', sans-serif;

  /* Secondary: Technical */
  --font-body: 'Rajdhani', sans-serif;

  font-size: clamp(14px, 2vw, 18px);
}

body {
  font-family: var(--font-body);
  font-weight: 400;
  letter-spacing: 0.05em;
  color: var(--primary-color);
}

h1, h2, h3, .display {
  font-family: var(--font-display);
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 0.2em;
}
```

---

## 🔲 Grid Background

### The Grid Effect
```css
.the-grid {
  background-color: var(--background-color);
  background-image:
    /* Horizontal lines */
    linear-gradient(
      0deg,
      transparent 24%,
      var(--grid-color) 25%,
      var(--grid-color) 26%,
      transparent 27%,
      transparent 74%,
      var(--grid-color) 75%,
      var(--grid-color) 76%,
      transparent 77%,
      transparent
    ),
    /* Vertical lines */
    linear-gradient(
      90deg,
      transparent 24%,
      var(--grid-color) 25%,
      var(--grid-color) 26%,
      transparent 27%,
      transparent 74%,
      var(--grid-color) 75%,
      var(--grid-color) 76%,
      transparent 77%,
      transparent
    );
  background-size: 50px 50px;
}

/* Perspective Grid */
.perspective-grid {
  background-color: var(--background-color);
  background-image:
    linear-gradient(var(--grid-color) 1px, transparent 1px),
    linear-gradient(90deg, var(--grid-color) 1px, transparent 1px);
  background-size: 50px 50px;
  transform: perspective(500px) rotateX(60deg);
  transform-origin: center bottom;
}
```

### Grid Animation
```css
@keyframes gridScroll {
  0% { background-position: 0 0; }
  100% { background-position: 0 50px; }
}

.grid-animated {
  animation: gridScroll 2s linear infinite;
}
```

---

## ✨ Neon Effects

### Glow Classes
```css
.neon-glow {
  text-shadow:
    0 0 5px var(--primary-color),
    0 0 10px var(--primary-color),
    0 0 20px var(--primary-color),
    0 0 40px var(--primary-color);
}

.neon-box {
  box-shadow:
    0 0 5px var(--primary-color),
    0 0 10px var(--primary-color),
    0 0 20px var(--primary-color),
    inset 0 0 10px rgba(0, 212, 255, 0.1);
}

.neon-border {
  border: 1px solid var(--primary-color);
  box-shadow:
    0 0 5px var(--primary-color),
    inset 0 0 5px var(--primary-color);
}
```

### Pulse Animation
```css
@keyframes neonPulse {
  0%, 100% {
    opacity: 1;
    filter: brightness(1);
  }
  50% {
    opacity: 0.8;
    filter: brightness(1.2);
  }
}

.pulse {
  animation: neonPulse 2s ease-in-out infinite;
}
```

### Light Trail Effect
```css
@keyframes lightTrail {
  0% {
    transform: translateX(-100%);
    opacity: 0;
  }
  50% {
    opacity: 1;
  }
  100% {
    transform: translateX(200%);
    opacity: 0;
  }
}

.light-trail {
  position: relative;
  overflow: hidden;
}

.light-trail::after {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 50%;
  height: 100%;
  background: linear-gradient(
    90deg,
    transparent,
    rgba(0, 212, 255, 0.4),
    transparent
  );
  animation: lightTrail 3s ease-in-out infinite;
}
```

---

## 💠 Hexagonal Components

### Hexagon Button
```css
.btn-hex {
  position: relative;
  display: inline-block;
  padding: 1rem 2rem;

  font-family: var(--font-display);
  font-size: 0.9rem;
  text-transform: uppercase;
  letter-spacing: 0.1em;

  color: var(--primary-color);
  background: transparent;
  border: none;

  cursor: pointer;
  transition: all 0.3s ease;
}

.btn-hex::before,
.btn-hex::after {
  content: '';
  position: absolute;
  left: 0;
  right: 0;
  height: 2px;
  background: var(--primary-color);
  box-shadow: var(--glow-soft);
}

.btn-hex::before { top: 0; }
.btn-hex::after { bottom: 0; }

.btn-hex:hover {
  background: rgba(0, 212, 255, 0.1);
  box-shadow: var(--glow-strong);
}
```

### Diamond Border
```css
.diamond-frame {
  position: relative;
  padding: 2rem;
  background: var(--surface-color);
}

.diamond-frame::before {
  content: '';
  position: absolute;
  inset: 0;
  border: 1px solid var(--primary-color);
  clip-path: polygon(
    20px 0,
    100% 0,
    100% calc(100% - 20px),
    calc(100% - 20px) 100%,
    0 100%,
    0 20px
  );
  box-shadow: var(--glow-soft);
}
```

---

## 📐 Layout Container

### Identity Disc Container
```css
.disc-container {
  width: min(95vw, 1400px);
  height: 90vh;

  display: grid;
  grid-template-rows: auto 1fr auto;

  background: var(--surface-color);
  border: 2px solid var(--primary-color);
  border-radius: 4px;

  box-shadow:
    0 0 20px rgba(0, 212, 255, 0.3),
    inset 0 0 60px rgba(0, 212, 255, 0.05);

  overflow: hidden;
}

.disc-header {
  display: flex;
  justify-content: space-between;
  align-items: center;

  padding: 1rem 2rem;
  border-bottom: 1px solid var(--primary-color);

  background: linear-gradient(
    180deg,
    rgba(0, 212, 255, 0.1) 0%,
    transparent 100%
  );
}

.disc-main {
  padding: 2rem;
  overflow: auto;
}

.disc-footer {
  display: flex;
  justify-content: center;
  gap: 2rem;

  padding: 1rem;
  border-top: 1px solid var(--primary-color);
}
```

---

## 🔘 UI Components

### Buttons
```css
.btn-tron {
  font-family: var(--font-display);
  font-size: 0.85rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.15em;

  padding: 0.75rem 2rem;

  color: var(--primary-color);
  background: transparent;
  border: 2px solid var(--primary-color);

  cursor: pointer;
  transition: all 0.3s ease;

  position: relative;
  overflow: hidden;
}

.btn-tron::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(
    90deg,
    transparent,
    rgba(0, 212, 255, 0.2),
    transparent
  );
  transition: left 0.5s ease;
}

.btn-tron:hover {
  background: rgba(0, 212, 255, 0.1);
  box-shadow:
    0 0 10px var(--primary-color),
    0 0 20px var(--primary-color),
    inset 0 0 10px rgba(0, 212, 255, 0.1);
}

.btn-tron:hover::before {
  left: 100%;
}

.btn-tron.orange {
  --primary-color: #ff6600;
}
```

### Input Fields
```css
.input-tron {
  font-family: var(--font-body);
  font-size: 1rem;
  font-weight: 500;

  width: 100%;
  padding: 0.75rem 1rem;

  color: var(--primary-color);
  background: rgba(0, 212, 255, 0.05);
  border: 1px solid rgba(0, 212, 255, 0.3);
  border-bottom: 2px solid var(--primary-color);

  transition: all 0.3s ease;
}

.input-tron:focus {
  outline: none;
  background: rgba(0, 212, 255, 0.1);
  border-color: var(--primary-color);
  box-shadow:
    0 0 10px rgba(0, 212, 255, 0.3),
    inset 0 0 10px rgba(0, 212, 255, 0.05);
}

.input-tron::placeholder {
  color: rgba(0, 212, 255, 0.4);
}
```

### Progress Bar (Digital)
```css
.progress-tron {
  width: 100%;
  height: 8px;

  background: rgba(0, 212, 255, 0.1);
  border: 1px solid rgba(0, 212, 255, 0.3);

  position: relative;
  overflow: hidden;
}

.progress-tron::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  height: 100%;
  width: var(--progress, 0%);

  background: linear-gradient(
    90deg,
    var(--primary-color),
    rgba(0, 212, 255, 0.6)
  );

  box-shadow:
    0 0 10px var(--primary-color),
    0 0 20px var(--primary-color);

  transition: width 0.5s ease;
}

/* Segmented Digital */
.progress-tron.digital {
  background: repeating-linear-gradient(
    90deg,
    transparent 0px,
    transparent 8px,
    rgba(0, 212, 255, 0.2) 8px,
    rgba(0, 212, 255, 0.2) 10px
  );
}
```

### Cards/Panels
```css
.panel-tron {
  background: rgba(0, 212, 255, 0.02);
  border: 1px solid rgba(0, 212, 255, 0.2);

  padding: 1.5rem;
  margin: 1rem 0;

  position: relative;
}

.panel-tron::before,
.panel-tron::after {
  content: '';
  position: absolute;
  width: 20px;
  height: 20px;
  border: 2px solid var(--primary-color);
}

.panel-tron::before {
  top: -1px;
  left: -1px;
  border-right: none;
  border-bottom: none;
}

.panel-tron::after {
  bottom: -1px;
  right: -1px;
  border-left: none;
  border-top: none;
}

.panel-tron .panel-header {
  font-family: var(--font-display);
  font-size: 0.9rem;
  letter-spacing: 0.2em;
  text-transform: uppercase;

  padding-bottom: 0.5rem;
  margin-bottom: 1rem;
  border-bottom: 1px solid rgba(0, 212, 255, 0.3);
}
```

---

## 📊 Data Displays

### Digital Readout
```css
.readout {
  font-family: var(--font-display);
  font-size: 2.5rem;
  font-weight: 900;

  color: var(--primary-color);
  text-shadow:
    0 0 10px var(--primary-color),
    0 0 20px var(--primary-color);

  letter-spacing: 0.1em;
}

.readout-label {
  font-family: var(--font-body);
  font-size: 0.8rem;
  font-weight: 300;
  text-transform: uppercase;
  letter-spacing: 0.3em;
  color: rgba(0, 212, 255, 0.6);
}
```

### Circuit Divider
```css
.circuit-divider {
  height: 2px;
  margin: 2rem 0;
  background: linear-gradient(
    90deg,
    transparent,
    var(--primary-color) 20%,
    var(--primary-color) 80%,
    transparent
  );
  position: relative;
}

.circuit-divider::before {
  content: '';
  position: absolute;
  left: 50%;
  top: 50%;
  transform: translate(-50%, -50%);
  width: 10px;
  height: 10px;
  background: var(--primary-color);
  border-radius: 50%;
  box-shadow: 0 0 15px var(--primary-color);
}
```

---

## 🎯 Implementation Example

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Guardian Agent - The Grid</title>
  <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Rajdhani:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="tron-legacy.css">
</head>
<body class="the-grid">
  <div class="disc-container">
    <header class="disc-header">
      <h1 class="neon-glow">GUARDIAN AGENT</h1>
      <span class="pulse">◉ CONNECTED TO THE GRID</span>
    </header>

    <main class="disc-main">
      <div class="panel-tron light-trail">
        <div class="panel-header">SECURITY SCAN STATUS</div>

        <div class="readout">412</div>
        <div class="readout-label">Scanners Active</div>

        <div class="circuit-divider"></div>

        <div class="progress-tron digital" style="--progress: 78%"></div>
      </div>
    </main>

    <footer class="disc-footer">
      <button class="btn-tron">INITIALIZE SCAN</button>
      <button class="btn-tron orange">DEREZZ</button>
    </footer>
  </div>
</body>
</html>
```

---

## 🔄 Comparison: Fallout vs Tron

| Aspecto | Fallout | Tron |
|---------|---------|------|
| **Era** | 1950s Retro | 2010s Digital |
| **Cores** | Âmbar/Verde | Cyan/Azul |
| **Font** | VT323 Terminal | Orbitron Futuristic |
| **Efeitos** | CRT Scanlines | Neon Glow |
| **Grid** | Não | Grid Lines |
| **Mood** | Post-apocalyptic | Digital frontier |

---

*Design System: Guardian Agent v1.0 - Tron Legacy Edition*
