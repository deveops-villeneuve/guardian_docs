---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_ac02d2_BLADE_RUNNER"
original_path: "Project_Documentations/14_Genesis/Design_Systems/BLADE_RUNNER.md"
migration_date: "2026-01-31"
---

# Blade Runner

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Design_Systems/BLADE_RUNNER.md`*

---

# 🌧️ Blade Runner UI - Design System

> Blade Runner 2049 Cyberpunk Design System para Guardian Agent

**Inspiração**: Blade Runner (1982) + Blade Runner 2049 (2017)

---

## 🎨 Paleta de Cores

### Blade Runner Neo-Noir
```css
:root {
  /* Primary: Hologram Pink/Orange */
  --primary-color: #ff2a6d;       /* Neon Pink */
  --secondary-color: #d400ff;     /* Purple */
  --tertiary-color: #00f3ff;      /* Cyan Accent */
  --accent-color: #f7b32b;        /* Amber Warning */

  /* Background: Dystopian Night */
  --background-color: #0d0d0d;
  --surface-color: #1a1a2e;
  --surface-elevated: #16213e;

  /* Rain & Fog */
  --fog-color: rgba(100, 100, 120, 0.1);
  --rain-color: rgba(0, 243, 255, 0.3);

  /* Text */
  --text-primary: #e0e0e0;
  --text-secondary: #a0a0a0;
  --text-accent: var(--primary-color);
}
```

### Tier Color Variants
```css
/* Demo Tier - Hologram Pink */
.tier-demo {
  --primary-color: #ff2a6d;
  --glow-color: rgba(255, 42, 109, 0.6);
}

/* Pro Tier - Replicant Cyan */
.tier-pro {
  --primary-color: #00f3ff;
  --glow-color: rgba(0, 243, 255, 0.6);
}

/* Premium Tier - Purple Haze */
.tier-premium {
  --primary-color: #d400ff;
  --glow-color: rgba(212, 0, 255, 0.6);
}

/* Enterprise Tier - Wallace Gold */
.tier-enterprise {
  --primary-color: #f7b32b;
  --glow-color: rgba(247, 179, 43, 0.6);
}

/* Admin Tier - K's Orange */
.tier-admin {
  --primary-color: #ff6600;
  --glow-color: rgba(255, 102, 0, 0.8);
}
```

---

## 🔤 Typography

### Font Stack
```css
@import url('https://fonts.googleapis.com/css2?family=Blade+Runner+Movie+Font&family=Exo+2:wght@100;300;400;600;700&family=Michroma&display=swap');

/* Fallback for copyright-safe fonts */
@import url('https://fonts.googleapis.com/css2?family=Audiowide&family=Exo+2:wght@100;300;400;600;700&display=swap');

:root {
  /* Primary: Futuristic display */
  --font-display: 'Audiowide', 'Michroma', sans-serif;

  /* Secondary: Body text */
  --font-body: 'Exo 2', sans-serif;

  font-size: clamp(14px, 2vw, 18px);
}

body {
  font-family: var(--font-body);
  font-weight: 300;
  letter-spacing: 0.05em;
  color: var(--text-primary);
}

h1, h2, .display {
  font-family: var(--font-display);
  font-weight: 400;
  letter-spacing: 0.15em;
  text-transform: uppercase;
}

h3, h4 {
  font-family: var(--font-body);
  font-weight: 600;
  letter-spacing: 0.1em;
}
```

---

## 🌧️ Rain Effects

### Animated Rain Background
```css
@keyframes rain {
  0% {
    background-position: 0 0;
  }
  100% {
    background-position: 20px 500px;
  }
}

.rain-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  pointer-events: none;
  z-index: 1000;

  background-image:
    repeating-linear-gradient(
      transparent,
      transparent 3px,
      rgba(0, 243, 255, 0.03) 3px,
      rgba(0, 243, 255, 0.03) 4px
    ),
    repeating-linear-gradient(
      90deg,
      transparent,
      transparent 10px,
      rgba(0, 243, 255, 0.02) 10px,
      rgba(0, 243, 255, 0.02) 11px
    );

  animation: rain 0.5s linear infinite;
  opacity: 0.5;
}
```

### Fog/Smoke Effect
```css
@keyframes fog {
  0%, 100% {
    opacity: 0.3;
    transform: translateX(0);
  }
  50% {
    opacity: 0.5;
    transform: translateX(20px);
  }
}

.fog-layer {
  position: absolute;
  bottom: 0;
  left: 0;
  width: 100%;
  height: 30%;

  background: linear-gradient(
    to top,
    rgba(100, 100, 120, 0.3),
    transparent
  );

  animation: fog 10s ease-in-out infinite;
  pointer-events: none;
}
```

---

## ✨ Neon & Hologram Effects

### Neon Glow
```css
.neon-pink {
  color: var(--primary-color);
  text-shadow:
    0 0 5px var(--primary-color),
    0 0 10px var(--primary-color),
    0 0 20px var(--primary-color),
    0 0 40px var(--primary-color),
    0 0 80px var(--primary-color);
}

.neon-cyan {
  color: var(--tertiary-color);
  text-shadow:
    0 0 5px var(--tertiary-color),
    0 0 10px var(--tertiary-color),
    0 0 20px var(--tertiary-color),
    0 0 40px var(--tertiary-color);
}
```

### Hologram Flicker
```css
@keyframes hologramFlicker {
  0%, 100% {
    opacity: 1;
    filter: hue-rotate(0deg);
  }
  10% { opacity: 0.8; }
  20% { opacity: 1; }
  40% {
    opacity: 0.9;
    filter: hue-rotate(5deg);
  }
  60% { opacity: 1; }
  80% {
    opacity: 0.95;
    transform: translateX(1px);
  }
  90% { opacity: 1; }
}

.hologram {
  animation: hologramFlicker 4s ease-in-out infinite;

  /* Chromatic aberration effect */
  text-shadow:
    2px 0 0 rgba(255, 0, 0, 0.3),
    -2px 0 0 rgba(0, 255, 255, 0.3);
}
```

### Scan Line Animation
```css
@keyframes scanLine {
  0% { top: -100%; }
  100% { top: 100%; }
}

.scan-effect {
  position: relative;
  overflow: hidden;
}

.scan-effect::after {
  content: '';
  position: absolute;
  left: 0;
  top: -100%;
  width: 100%;
  height: 50%;

  background: linear-gradient(
    to bottom,
    transparent,
    rgba(255, 42, 109, 0.1),
    rgba(255, 42, 109, 0.2),
    rgba(255, 42, 109, 0.1),
    transparent
  );

  animation: scanLine 3s ease-in-out infinite;
}
```

---

## 📐 Layout Container

### Dystopian Container
```css
.blade-container {
  width: min(95vw, 1400px);
  min-height: 90vh;

  display: grid;
  grid-template-rows: auto 1fr auto;

  background:
    linear-gradient(
      135deg,
      var(--surface-color) 0%,
      var(--surface-elevated) 50%,
      var(--surface-color) 100%
    );

  border: 1px solid rgba(255, 42, 109, 0.3);
  border-top: 3px solid var(--primary-color);

  box-shadow:
    0 0 30px rgba(255, 42, 109, 0.2),
    inset 0 0 60px rgba(0, 0, 0, 0.5);

  position: relative;
  overflow: hidden;
}

.blade-header {
  display: flex;
  justify-content: space-between;
  align-items: center;

  padding: 1.5rem 2rem;

  background: linear-gradient(
    90deg,
    rgba(255, 42, 109, 0.1),
    transparent
  );

  border-bottom: 1px solid rgba(255, 42, 109, 0.2);
}

.blade-main {
  padding: 2rem;
  overflow: auto;
}

.blade-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;

  padding: 1rem 2rem;

  background: rgba(0, 0, 0, 0.3);
  border-top: 1px solid rgba(255, 42, 109, 0.2);
}
```

---

## 🔘 UI Components

### Buttons
```css
.btn-blade {
  font-family: var(--font-body);
  font-size: 0.9rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.15em;

  padding: 0.75rem 2rem;

  color: var(--primary-color);
  background: transparent;
  border: 1px solid var(--primary-color);

  cursor: pointer;
  transition: all 0.3s ease;

  position: relative;
  overflow: hidden;
}

.btn-blade::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(
    90deg,
    transparent,
    rgba(255, 42, 109, 0.4),
    transparent
  );
  transition: left 0.5s ease;
}

.btn-blade:hover {
  background: rgba(255, 42, 109, 0.1);
  box-shadow:
    0 0 15px rgba(255, 42, 109, 0.5),
    inset 0 0 15px rgba(255, 42, 109, 0.1);
  transform: translateY(-2px);
}

.btn-blade:hover::before {
  left: 100%;
}

.btn-blade.warning {
  --primary-color: #f7b32b;
}

.btn-blade.danger {
  --primary-color: #ff3333;
}

.btn-blade.cyan {
  --primary-color: #00f3ff;
}
```

### Input Fields
```css
.input-blade {
  font-family: var(--font-body);
  font-size: 1rem;
  font-weight: 300;

  width: 100%;
  padding: 0.75rem 1rem;

  color: var(--text-primary);
  background: rgba(26, 26, 46, 0.8);
  border: 1px solid rgba(255, 42, 109, 0.3);
  border-left: 3px solid var(--primary-color);

  transition: all 0.3s ease;
}

.input-blade:focus {
  outline: none;
  background: rgba(26, 26, 46, 1);
  border-color: var(--primary-color);
  box-shadow:
    0 0 10px rgba(255, 42, 109, 0.3),
    inset 0 0 10px rgba(255, 42, 109, 0.05);
}

.input-blade::placeholder {
  color: rgba(160, 160, 160, 0.5);
  font-style: italic;
}
```

### Progress Bar (Replicant Data)
```css
.progress-blade {
  width: 100%;
  height: 6px;

  background: rgba(255, 42, 109, 0.1);
  border: 1px solid rgba(255, 42, 109, 0.3);

  position: relative;
  overflow: hidden;
}

.progress-blade::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  height: 100%;
  width: var(--progress, 0%);

  background: linear-gradient(
    90deg,
    var(--primary-color),
    var(--tertiary-color)
  );

  box-shadow:
    0 0 10px var(--primary-color),
    0 0 20px var(--primary-color);

  transition: width 0.5s ease;
}

/* Glitch effect on progress */
.progress-blade::after {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  height: 100%;
  width: 100%;

  background: repeating-linear-gradient(
    90deg,
    transparent 0px,
    transparent 2px,
    rgba(255, 42, 109, 0.1) 2px,
    rgba(255, 42, 109, 0.1) 4px
  );
}
```

### Cards/Panels
```css
.panel-blade {
  background:
    linear-gradient(
      135deg,
      rgba(26, 26, 46, 0.9),
      rgba(22, 33, 62, 0.9)
    );

  border: 1px solid rgba(255, 42, 109, 0.2);
  border-left: 3px solid var(--primary-color);

  padding: 1.5rem;
  margin: 1rem 0;

  position: relative;
  overflow: hidden;
}

.panel-blade::before {
  content: '//';
  position: absolute;
  top: 10px;
  right: 15px;
  font-family: var(--font-display);
  font-size: 0.7rem;
  color: rgba(255, 42, 109, 0.3);
}

.panel-blade .panel-header {
  font-family: var(--font-display);
  font-size: 0.85rem;
  letter-spacing: 0.2em;
  color: var(--primary-color);

  padding-bottom: 0.75rem;
  margin-bottom: 1rem;

  border-bottom: 1px solid rgba(255, 42, 109, 0.2);
}
```

---

## 📊 Data Displays

### Replicant ID Card
```css
.id-card {
  display: grid;
  grid-template-columns: auto 1fr;
  gap: 1.5rem;

  padding: 1.5rem;
  background: var(--surface-color);
  border: 1px solid rgba(255, 42, 109, 0.3);

  position: relative;
}

.id-card::after {
  content: 'NEXUS-6';
  position: absolute;
  top: 0;
  right: 0;
  padding: 0.25rem 0.75rem;

  font-family: var(--font-display);
  font-size: 0.7rem;

  background: var(--primary-color);
  color: var(--background-color);
}

.id-photo {
  width: 100px;
  height: 120px;
  border: 2px solid var(--primary-color);

  background: repeating-linear-gradient(
    0deg,
    rgba(255, 42, 109, 0.1) 0px,
    rgba(255, 42, 109, 0.1) 1px,
    transparent 1px,
    transparent 3px
  );
}

.id-details {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.id-field {
  display: flex;
  gap: 0.5rem;
}

.id-label {
  font-size: 0.75rem;
  color: var(--text-secondary);
  text-transform: uppercase;
  min-width: 80px;
}

.id-value {
  font-weight: 600;
  color: var(--text-primary);
}
```

### Baseline Test Display
```css
.baseline-test {
  font-family: var(--font-body);
  text-align: center;
  padding: 2rem;

  background: rgba(0, 0, 0, 0.5);
  border: 1px solid rgba(0, 243, 255, 0.3);
}

.baseline-prompt {
  font-size: 1.5rem;
  font-weight: 300;
  color: var(--tertiary-color);
  margin-bottom: 1rem;

  animation: hologramFlicker 3s ease-in-out infinite;
}

.baseline-response {
  font-size: 2rem;
  font-weight: 600;
  color: var(--text-primary);

  text-shadow: 0 0 10px rgba(255, 255, 255, 0.5);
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
  <title>Guardian Agent - Nexus Terminal</title>
  <link href="https://fonts.googleapis.com/css2?family=Audiowide&family=Exo+2:wght@300;400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="blade-runner.css">
</head>
<body>
  <div class="rain-overlay"></div>

  <div class="blade-container">
    <header class="blade-header">
      <h1 class="neon-pink hologram">GUARDIAN AGENT</h1>
      <span class="neon-cyan">NEXUS TERMINAL v6.0</span>
    </header>

    <main class="blade-main">
      <div class="panel-blade scan-effect">
        <div class="panel-header">SECURITY ANALYSIS</div>

        <div class="baseline-test">
          <div class="baseline-prompt">INTERLINKED</div>
          <div class="baseline-response">WITHIN CELLS</div>
        </div>

        <div class="progress-blade" style="--progress: 85%; margin-top: 2rem;"></div>
      </div>

      <div class="fog-layer"></div>
    </main>

    <footer class="blade-footer">
      <button class="btn-blade">INITIATE SCAN</button>
      <button class="btn-blade cyan">BASELINE</button>
      <button class="btn-blade danger">RETIRE</button>
    </footer>
  </div>
</body>
</html>
```

---

## 🔄 Comparison: Fallout vs Tron vs Blade Runner

| Aspecto | Fallout | Tron | Blade Runner |
|---------|---------|------|--------------|
| **Era** | 1950s Retro | 2010s Digital | Dystopian Noir |
| **Cores** | Âmbar/Verde | Cyan/Azul | Pink/Cyan/Purple |
| **Font** | VT323 | Orbitron | Audiowide/Exo 2 |
| **Efeitos** | CRT Scanlines | Neon Grid | Rain/Hologram |
| **Mood** | Post-apocalyptic | Digital frontier | Cyberpunk noir |
| **Animações** | Flicker | Pulse | Hologram glitch |

---

*Design System: Guardian Agent v1.0 - Blade Runner Edition*
