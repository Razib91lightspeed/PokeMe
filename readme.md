# Elderly Safety App (Nordic) — Technical Architecture (iOS + Android)

## 1) Goal & Core Flow

**Goal:** Support elderly users living alone by monitoring "activity" and escalating alerts.

**Activity signals:** Any explicit interaction (button tap, "I'm OK" confirmation, sending a message), optionally passive signals (optional: scheduled check-in notifications).

### Alert Rules

| Rule | Trigger | Action |
|------|---------|--------|
| **Rule A** | No activity for 12 hours | Send automated alerts to all trusted contacts |
| **Rule B** | No response from contacts for 20 hours (call/confirm) | Escalate to emergency services (112) with strong safeguards |

&gt; **Note:** In many Nordic countries, automatic calling to 112 is legally/operationally sensitive. The architecture supports it technically, but production release should include local compliance review and, if needed, replace auto-call with "auto-call + 30s countdown" or "auto-call to 24/7 operator/partner" depending on local regulations.

---

## 2) High-Level Architecture

### Components

| # | Component | Description |
|---|-----------|-------------|
| 1 | **Mobile App** (iOS/Android) | Contact management, check-in UX, alerts status, emergency workflow. Local scheduling + background-safe mechanisms. |
| 2 | **Backend API** | User/device registry, contact list, policy rules, event ingestion |
| 3 | **Event & Rules Engine** | Tracks last activity timestamps and response states. Triggers notifications + escalation logic |
| 4 | **Notification Service** | Push notifications to user + SMS fallback for contacts (optional) |
| 5 | **Telephony/Emergency Module** | Places phone call (device call) to 112 when escalation confirmed (with safeguards) |
| 6 | **Observability + Audit** | Tamper-evident audit logs, monitoring, and alerting for system health |

### Data Flow Summary

```mermaid
graph TD
    A[App Activity Event] --> B[Backend Storage]
    B --> C[Update last_activity_at]
    C --> D{Rules Engine Timer}
    
    D -- +12 Hours --> E[Notify Contacts via Push/SMS]
    E --> F[Request User Confirmation]
    
    D -- +20 Hours & No Confirmation --> G[Trigger Emergency Escalation]
    G --> H[Loud/Persistent User Alert]
    H --> I[Countdown UI Displayed]
    
    I -- Not Canceled --> J[Initiate Emergency Call to 112]
```

---

## 3) Mobile Frontend Architecture

### Recommended Mobile Stack

| Option | Approach | Pros | Cons |
|--------|----------|------|------|
| **A** | Flutter (cross-platform) | Fastest development, good accessibility, consistent UI, strong ecosystem | Background constraints still require native hooks (Flutter + native modules) |
| **B** | Native: Swift (iOS) + Kotlin (Android) | Best control for background execution, telephony, and OS-specific reliability | Higher development effort |

**Suggested approach for this use case:** Native iOS/Android for maximum reliability in background + emergency flows, with shared backend services.

### Mobile App Modules

| Module | Function |
|--------|----------|
| **Onboarding & Consent (GDPR)** | User registration, legal compliance, data consent |
| **Trusted Contacts** | CRUD contacts, validate phone numbers, consent messaging templates |
| **Activity Tracker** | Writes local "last activity" and syncs to backend |
| **Check-in UX** | Big "I'm OK" button, scheduled reminders, simple confirmations |
| **Emergency Flow** | Loud alerts, countdown UI, cancel/confirm mechanisms, auto-dial 112 |
| **Settings** | Notification preferences, quiet hours, contact management |

---
# End
