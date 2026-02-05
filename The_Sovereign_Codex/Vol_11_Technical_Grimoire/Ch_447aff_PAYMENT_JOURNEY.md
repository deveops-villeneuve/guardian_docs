---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_447aff_PAYMENT_JOURNEY"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/PAYMENT_JOURNEY.md"
migration_date: "2026-01-31"
---

# Payment Journey

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/PAYMENT_JOURNEY.md`*

---

# 💳 Payment Journey

> **Jornada de Meios de Pagamento do Guardian Agent**

Este documento mapeia a jornada completa de pagamento, desde a seleção do tier até a ativação da assinatura.

---

## 🎯 Visão Geral

```
┌─────────────────────────────────────────────────────────────┐
│                    PAYMENT JOURNEY                           │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Demo (Free)  →  Pro  →  Premium  →  Ultra  →  Enterprise  │
│       ↓            ↓         ↓          ↓           ↓       │
│     ISIS        Stripe    Stripe     Stripe      Custom     │
│                   ↓         ↓          ↓           ↓        │
│                 Card      Card       Card      Invoice      │
│                 PIX       PIX        PIX       Contract     │
│                 Crypto    Crypto     Crypto                 │
│                 (USDT)    (USDC)     (USDT/C)              │
└─────────────────────────────────────────────────────────────┘
```

---

## 💰 Pricing Tiers

| Tier | Preço | Pagamento | Features |
|------|-------|-----------|----------|
| **Demo** | $0 | Grátis | ISIS Mirror, 1 scan/dia |
| **Pro** | $29/mês | Card/PIX | 10 serviços, 100 scans/mês |
| **Premium** | $99/mês | Card/PIX/Crypto | 25 serviços, AI insights |
| **Ultra** | $299/mês | Card/PIX/Crypto | 50 serviços, auto-remediation |
| **Enterprise** | Custom | Invoice/Crypto | Ilimitado, SLA, suporte dedicado |

---

## 🔄 Jornada de Pagamento - Fluxo Completo

```mermaid
flowchart TB
    subgraph DISCOVERY["1️⃣ Discovery"]
        LANDING["Landing Page"]
        PRICING["Pricing Page"]
        COMPARE["Compare Tiers"]
    end

    subgraph SELECTION["2️⃣ Selection"]
        SELECT_TIER["Select Tier"]
        BILLING_CYCLE["Monthly/Annual"]
    end

    subgraph CHECKOUT["3️⃣ Checkout"]
        AUTH["Login/Register"]
        PAYMENT_METHOD["Select Payment Method"]
        STRIPE["Stripe Checkout"]
    end

    subgraph PAYMENT["4️⃣ Payment"]
        CARD["Credit Card"]
        PIX["PIX (Brazil)"]
        CRYPTO["Crypto (USDT/USDC)"]
        INVOICE["Invoice (Enterprise)"]
    end

    subgraph ACTIVATION["5️⃣ Activation"]
        WEBHOOK["Payment Webhook"]
        ACTIVATE["Activate Tier"]
        WELCOME["Welcome Email"]
    end

    LANDING --> PRICING --> COMPARE
    COMPARE --> SELECT_TIER --> BILLING_CYCLE
    BILLING_CYCLE --> AUTH --> PAYMENT_METHOD
    PAYMENT_METHOD --> STRIPE

    STRIPE --> CARD
    STRIPE --> PIX
    STRIPE --> CRYPTO
    STRIPE --> INVOICE

    CARD --> WEBHOOK
    PIX --> WEBHOOK
    CRYPTO --> WEBHOOK
    INVOICE --> WEBHOOK

    WEBHOOK --> ACTIVATE --> WELCOME

    style DISCOVERY fill:#e3f2fd,stroke:#1565c0
    style SELECTION fill:#e8f5e9,stroke:#2e7d32
    style CHECKOUT fill:#fff3e0,stroke:#ef6c00
    style PAYMENT fill:#fce4ec,stroke:#c2185b
    style ACTIVATION fill:#f3e5f5,stroke:#7b1fa2
```

---

## 💳 Métodos de Pagamento

### Credit Card (Stripe)

```mermaid
sequenceDiagram
    participant U as User
    participant F as Frontend
    participant S as Stripe
    participant B as Backend
    participant DB as Database

    U->>F: Select Credit Card
    F->>S: Create PaymentIntent
    S-->>F: clientSecret
    F->>F: Show Stripe Elements
    U->>F: Enter card details
    F->>S: Confirm payment
    S-->>F: Payment success
    S->>B: Webhook: payment_intent.succeeded
    B->>DB: Update subscription
    B->>U: Welcome email
```

### PIX (Brasil)

```mermaid
sequenceDiagram
    participant U as User
    participant F as Frontend
    participant S as Stripe
    participant B as Backend

    U->>F: Select PIX
    F->>S: Create PIX payment
    S-->>F: QR Code + Copy/Paste code
    F->>F: Display QR Code
    U->>U: Scan with bank app
    U->>BANK: Confirm payment
    BANK->>S: Payment confirmed
    S->>B: Webhook: payment_intent.succeeded
    B->>B: Activate subscription
```

### 🪙 Crypto (USDT/USDC)

```mermaid
sequenceDiagram
    participant U as User
    participant F as Frontend
    participant CP as Coinbase Commerce
    participant B as Backend
    participant BC as Blockchain

    U->>F: Select Crypto (USDT/USDC)
    F->>CP: Create Charge
    CP-->>F: { address, amount, qr_code }
    F->>F: Display wallet address + QR
    U->>WALLET: Send USDT/USDC
    WALLET->>BC: Transaction submitted
    BC->>CP: Confirmation (6 blocks)
    CP->>B: Webhook: charge:confirmed
    B->>B: Activate subscription
```

**Supported Cryptocurrencies:**

| Token | Network | Confirmation Time |
|-------|---------|------------------|
| **USDT** | Ethereum (ERC-20) | ~5 min |
| **USDT** | Polygon | ~30 sec |
| **USDC** | Ethereum (ERC-20) | ~5 min |
| **USDC** | Solana | ~15 sec |

---

## 🔔 Webhooks de Pagamento

### Eventos Stripe

| Evento | Ação |
|--------|------|
| `payment_intent.succeeded` | Ativar assinatura |
| `payment_intent.payment_failed` | Notificar usuário |
| `customer.subscription.updated` | Atualizar tier |
| `customer.subscription.deleted` | Downgrade para Demo |
| `invoice.payment_failed` | Retry + notificação |

### Endpoint

```python
# src/api/services/payment_webhook.py

@router.post("/webhook/stripe")
async def stripe_webhook(request: Request):
    payload = await request.body()
    sig_header = request.headers.get("stripe-signature")

    event = stripe.Webhook.construct_event(
        payload, sig_header, STRIPE_WEBHOOK_SECRET
    )

    if event.type == "payment_intent.succeeded":
        await activate_subscription(event.data.object)
    elif event.type == "customer.subscription.deleted":
        await downgrade_to_demo(event.data.object)
```

---

## 📊 Modelo de Dados - Subscription

```python
class Subscription(BaseModel):
    id: str
    user_id: str
    tier: Tier  # demo, pro, premium, ultra, enterprise
    status: str  # active, past_due, canceled
    stripe_subscription_id: str
    stripe_customer_id: str
    current_period_start: datetime
    current_period_end: datetime
    payment_method: str  # card, pix, crypto_usdt, crypto_usdc, invoice
    created_at: datetime
    updated_at: datetime
```

---

## 🔄 Upgrade/Downgrade Flow

```mermaid
flowchart LR
    subgraph UPGRADE["Upgrade"]
        PRO_UP["Pro → Premium"]
        PREM_UP["Premium → Ultra"]
        ULTRA_UP["Ultra → Enterprise"]
    end

    subgraph DOWNGRADE["Downgrade"]
        ENT_DOWN["Enterprise → Ultra"]
        ULTRA_DOWN["Ultra → Premium"]
        PREM_DOWN["Premium → Pro"]
        PRO_DOWN["Pro → Demo"]
    end

    PRO_UP -->|"Prorate"| PREM_UP -->|"Prorate"| ULTRA_UP
    ENT_DOWN -->|"Next cycle"| ULTRA_DOWN -->|"Next cycle"| PREM_DOWN -->|"Next cycle"| PRO_DOWN
```

---

## 🔗 Referências

- [AUTH_JOURNEY.md](./AUTH_JOURNEY.md)
- [FRONTEND_JOURNEY.md](./FRONTEND_JOURNEY.md)
- [Stripe Documentation](https://stripe.com/docs)

---

*Atualizado: 2026-01-02 | Release 06*
