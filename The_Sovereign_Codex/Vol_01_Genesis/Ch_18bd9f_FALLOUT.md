---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_18bd9f_FALLOUT"
original_path: "Project_Documentations/14_Genesis/Design_Systems/FALLOUT.md"
migration_date: "2026-01-31"
---

# Fallout

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Design_Systems/FALLOUT.md`*

---

# 🎮 Fallout Style UI - Design System

> Vault-Tec Pip-Boy 3000 Design System para Guardian Agent

**Referência**: [Creating a Fallout-Style UI Using Modern CSS](https://www.codemotion.com/magazine/frontend/creating-a-fallout-style-ui-using-modern-css/)

---

## 🎨 Paleta de Cores

### Guardian Variant (Âmbar/Verde)
```css
:root {
  /* Primary: Vault-Tec Amber */
  --primary-color: #00ff41;       /* Terminal Green */
  --secondary-color: #00cc33;     /* Dark Green */
  --tertiary-color: #ff3333;      /* Alert Red */
  --warning-color: #ffd52c;       /* Warning Amber */

  /* Background */
  --background-color: #0a0a0a;
  --surface-color: #111111;
  --overlay-color: rgba(0, 255, 65, 0.1);

  /* Text */
  --text-primary: #00ff41;
  --text-secondary: #00cc33;
  --text-muted: #00994d;
}
```

### Tier Color Variants
```css
/* Demo Tier - Classic Green */
.tier-demo { --primary-color: #00ff41; }

/* Pro Tier - Vault-Tec Amber */
.tier-pro { --primary-color: #ffd52c; }

/* Premium Tier - Electric Blue */
.tier-premium { --primary-color: #00d4ff; }

/* Enterprise Tier - Gold */
.tier-enterprise { --primary-color: #ffc107; }

/* Admin - Red Alert */
.tier-admin { --primary-color: #ff3333; }
```

---

## 🔤 Typography

### Font Stack
```css
@import url('https://fonts.googleapis.com/css2?family=VT323&family=Share+Tech+Mono&display=swap');

:root {
  /* Primary: Terminal font */
  --font-terminal: 'VT323', monospace;

  /* Secondary: Technical readout */
  --font-mono: 'Share Tech Mono', monospace;

  /* Responsive sizing */
  font-size: clamp(16px, 2.5vw, 24px);
}

body {
  font-family: var(--font-terminal);
  font-weight: 400;
  letter-spacing: 0.05em;
  line-height: 1.4;
}

/* Headers */
h1, h2, h3 {
  text-transform: uppercase;
  letter-spacing: 0.1em;
}

/* Code/Data */
code, .data-readout {
  font-family: var(--font-mono);
}
```

---

## 📺 CRT Effects

### Scanline Effect
```css
.crt-screen {
  /* Scanlines via mask */
  mask-image: linear-gradient(
    to bottom,
    rgba(0, 0, 0, 0.3) 50%,
    rgba(0, 0, 0, 1) 50%
  );
  mask-size: 100% 2px;

  /* Glow effect */
  text-shadow: 0 0 0.5rem var(--primary-color);

  /* Edge vignette */
  box-shadow: inset 0px 0px 3rem rgba(0, 255, 65, 0.3);
}
```

### CRT Flicker Animation
```css
@keyframes crtAnimation {
  0% { background-position: 0 0; }
  100% { background-position: 0 10000%; }
}

.crt-flicker {
  background-image: linear-gradient(
    0deg,
    transparent 10%,
    rgba(255, 255, 255, 0.05) 90%,
    transparent 100%
  );
  animation: crtAnimation 100s linear infinite;
  background-size: 100% 80%;
}
```

### Screen Glitch Effect
```css
@keyframes glitch {
  0%, 90%, 100% {
    transform: translate(0);
    filter: hue-rotate(0deg);
  }
  91% {
    transform: translate(-2px, 1px);
    filter: hue-rotate(90deg);
  }
  92% {
    transform: translate(2px, -1px);
    filter: hue-rotate(-90deg);
  }
}

.glitch:hover {
  animation: glitch 0.3s ease-in-out;
}
```

---

## 🚨 Alert Animations

### Blink Alert
```css
@keyframes blink-alert {
  0%, 60% {
    text-shadow: 0 0 0.5rem var(--primary-color);
    color: var(--primary-color);
  }
  70%, 100% {
    text-shadow: 0 0 1.5rem var(--tertiary-color);
    color: var(--tertiary-color);
  }
}

.alert-critical {
  animation: blink-alert 1s ease-out infinite;
}
```

### Pulse Glow
```css
@keyframes pulse-glow {
  0%, 100% {
    box-shadow: 0 0 5px var(--primary-color),
                0 0 10px var(--primary-color),
                0 0 20px var(--primary-color);
  }
  50% {
    box-shadow: 0 0 10px var(--primary-color),
                0 0 20px var(--primary-color),
                0 0 40px var(--primary-color);
  }
}

.glow-pulse {
  animation: pulse-glow 2s ease-in-out infinite;
}
```

---

## 📐 Layout Container

### Main Terminal Container
```css
.vault-container {
  width: 95vw;
  max-width: 1400px;
  height: 90vh;

  display: grid;
  grid-template-rows: auto 1fr auto;

  padding: 1rem;
  border: 3px solid var(--primary-color);
  border-radius: 8px;

  background: var(--background-color);
  color: var(--primary-color);

  /* Scanlines */
  mask-image: linear-gradient(to bottom, #0005 50%, #000 50%);
  mask-size: 100% 2px;

  /* Glow */
  text-shadow: 0 0 0.5rem;
  box-shadow:
    inset 0px 0px 3rem rgba(0, 255, 65, 0.2),
    0 0 20px rgba(0, 255, 65, 0.3);
}

.vault-header,
.vault-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0.5rem 0;
  border-bottom: 1px solid var(--secondary-color);
}

.vault-main {
  overflow: auto;
  padding: 1rem 0;
}
```

---

## 🔘 UI Components

### Buttons
```css
.btn-vault {
  font-family: var(--font-terminal);
  font-size: 1.2rem;
  text-transform: uppercase;
  letter-spacing: 0.1em;

  padding: 0.5rem 1.5rem;
  border: 2px solid var(--primary-color);
  background: transparent;
  color: var(--primary-color);

  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-vault:hover {
  background: var(--primary-color);
  color: var(--background-color);
  box-shadow: 0 0 15px var(--primary-color);
}

.btn-vault:active {
  transform: scale(0.98);
}

.btn-vault.danger {
  border-color: var(--tertiary-color);
  color: var(--tertiary-color);
}

.btn-vault.danger:hover {
  background: var(--tertiary-color);
}
```

### Input Fields
```css
.input-vault {
  font-family: var(--font-terminal);
  font-size: 1rem;

  width: 100%;
  padding: 0.5rem;

  border: 1px solid var(--secondary-color);
  border-bottom: 3px solid var(--primary-color);
  background: rgba(0, 255, 65, 0.05);
  color: var(--primary-color);

  text-shadow: 0 0 5px var(--primary-color);
}

.input-vault:focus {
  outline: none;
  border-color: var(--primary-color);
  box-shadow: 0 0 10px var(--primary-color);
}

.input-vault::placeholder {
  color: var(--text-muted);
}
```

### Progress Bars
```css
.progress-vault {
  width: 100%;
  height: 20px;

  border: 1px solid var(--primary-color);
  background: rgba(0, 255, 65, 0.1);

  position: relative;
  overflow: hidden;
}

.progress-vault::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  height: 100%;
  width: var(--progress, 0%);

  background: var(--primary-color);
  box-shadow: 0 0 10px var(--primary-color);

  transition: width 0.3s ease;
}

/* Segmented style */
.progress-vault.segmented {
  background: repeating-linear-gradient(
    to right,
    transparent 0px,
    transparent 8px,
    var(--secondary-color) 8px,
    var(--secondary-color) 10px
  );
}
```

### Cards/Panels
```css
.panel-vault {
  border: 2px solid var(--secondary-color);
  border-top: 4px solid var(--primary-color);

  padding: 1rem;
  margin: 1rem 0;

  background: rgba(0, 255, 65, 0.02);
}

.panel-vault .panel-header {
  display: flex;
  justify-content: space-between;
  align-items: center;

  margin-bottom: 0.5rem;
  padding-bottom: 0.5rem;
  border-bottom: 1px dashed var(--secondary-color);

  text-transform: uppercase;
  letter-spacing: 0.1em;
}
```

---

## 📊 Data Displays

### Stats Grid
```css
.stats-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
  gap: 1rem;
}

.stat-item {
  text-align: center;
  padding: 1rem;
  border: 1px solid var(--secondary-color);
}

.stat-value {
  font-size: 2rem;
  font-weight: bold;
  text-shadow: 0 0 10px var(--primary-color);
}

.stat-label {
  font-size: 0.8rem;
  text-transform: uppercase;
  color: var(--text-muted);
}
```

### Severity Indicators
```css
.severity {
  display: inline-block;
  padding: 0.2rem 0.5rem;
  font-size: 0.9rem;
  text-transform: uppercase;
  border: 1px solid;
}

.severity.critical {
  color: #ff0000;
  border-color: #ff0000;
  text-shadow: 0 0 5px #ff0000;
}

.severity.high {
  color: #ff6600;
  border-color: #ff6600;
  text-shadow: 0 0 5px #ff6600;
}

.severity.medium {
  color: #ffcc00;
  border-color: #ffcc00;
  text-shadow: 0 0 5px #ffcc00;
}

.severity.low {
  color: #00ff41;
  border-color: #00ff41;
  text-shadow: 0 0 5px #00ff41;
}
```

---

## 🖱️ Custom Cursor

```css
body {
  cursor: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="%2300ff41" d="M7,2l12,11.2l-5.8,0.5l3.3,7.3l-2.2,1l-3.2-7.4L7,18.5V2"/></svg>'), auto;
}

a, button, .clickable {
  cursor: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="%2300ff41" d="M11,1.5v9h3.5L9,19v-9H5.5L11,1.5z"/></svg>'), pointer;
}
```

---

## 📱 Responsive

```css
@media (max-width: 768px) {
  :root {
    font-size: 16px;
  }

  .vault-container {
    width: 100vw;
    height: 100vh;
    border-radius: 0;
  }

  .stats-grid {
    grid-template-columns: repeat(2, 1fr);
  }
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
  <title>Guardian Agent - Vault-Tec Terminal</title>
  <link href="https://fonts.googleapis.com/css2?family=VT323&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="vault-tec.css">
</head>
<body>
  <div class="vault-container crt-screen crt-flicker">
    <header class="vault-header">
      <h1>GUARDIAN AGENT</h1>
      <div class="status">SCAN STATUS: ACTIVE</div>
    </header>

    <main class="vault-main">
      <div class="panel-vault">
        <div class="panel-header">
          <span>SECURITY FINDINGS</span>
          <span class="alert-critical">⚠ 3 CRITICAL</span>
        </div>

        <div class="stats-grid">
          <div class="stat-item">
            <div class="stat-value">12</div>
            <div class="stat-label">Critical</div>
          </div>
          <div class="stat-item">
            <div class="stat-value">45</div>
            <div class="stat-label">High</div>
          </div>
          <div class="stat-item">
            <div class="stat-value">89</div>
            <div class="stat-label">Medium</div>
          </div>
        </div>
      </div>

      <div class="progress-vault segmented" style="--progress: 67%"></div>
    </main>

    <footer class="vault-footer">
      <button class="btn-vault">SCAN</button>
      <button class="btn-vault danger">ABORT</button>
    </footer>
  </div>
</body>
</html>
```

---

*Design System: Guardian Agent v1.0 - Vault-Tec Edition*
