# ExecutiveAI Pro - Plataforma SaaS de IA para Negócios

## Replit Environment Setup
**Status:** ✅ Configured and running (October 19, 2025)
- **Project Type:** Full-stack application with integrated Express + Vite server
- **Workflow:** Dev Server running on port 5000 ✅
- **Backend:** Express.js server with integrated Vite middleware (development) ✅
  - Simple server serving frontend with Vite middleware
  - Converted from CommonJS to ESM for compatibility
- **Frontend:** React + Vite on 0.0.0.0:5000 ✅
  - Binding to 0.0.0.0:5000 as required
  - HMR configured but may have WebSocket issues through Replit proxy (app works, manual refresh needed)
- **Database:** ⚠️ PostgreSQL needs to be created by user
  - User must create database via Tools → Database
  - Then run: `npm run db:push` to initialize schema
  - App has fallback mechanisms and works without DB for basic functionality
- **Deployment:** Configured for VM deployment ✅
  - Build: `npm run build`
  - Run: `npm start` (production mode with Express serving static files)
- **Dependencies:** All npm packages installed successfully ✅
- **Import:** ✅ GitHub import completed (October 19, 2025)
- **Port Configuration:** Integrated server on 0.0.0.0:5000
- **Application URL:** Accessible via Replit Webview
- **PWA Install Button:** Optimized for mobile - positioned at top-right, compact size (40px height on mobile) ✅
- **Platform Architecture:** ✅ Desktop and Mobile 100% separated (October 19, 2025)
  - Independent routing for Desktop and Mobile
  - Platform-specific layouts and components
  - Automatic platform detection with usePlatform hook
  - ✅ Direct imports used instead of React.lazy() (workaround for Vite HMR + Suspense bug)
  - ✅ Vite automatic code splitting in production builds ensures optimal bundle sizes
  - ✅ Production-ready with isolated bundles per platform
  - ✅ **Premium Mobile UI 2025** (October 19, 2025):
    - Compact header 56px with strong glassmorphism (`backdrop-blur-24px`)
    - Bottom navigation with haptic feedback and micro-interactions
    - Native mobile dashboard with bold typography and visual hierarchy
    - Premium components: GlassCard (3 variants), MetricCard, AnimatedNumber
    - RequestAnimationFrame-based animations for optimal performance
    - **100% Mobile-Native Pages** (October 19, 2025):
      - WhatsAppPage: Native QR code flow with glassmorphism, haptic feedback, status badges
      - NotFoundPage: Premium 404 with gradient text, quick links grid, ambient lights
      - WorkspacePage: Responsive padding optimization (px-4 → sm:px-8 → md:px-24)
      - 12/12 pages implement premium patterns from Notion, Linear, Stripe, Revolut, Bloomberg
      - Haptic feedback (3 levels: light 10ms, medium 20ms, heavy 30ms)
      - Swipe gestures, pull-to-refresh, long-press actions across pages
      - 📄 **[MOBILE_PAGES_ANALYSIS.md](MOBILE_PAGES_ANALYSIS.md)** - Complete mobile analysis

**Setup Details:**
- Integrated Express server with Vite middleware in development
- HMR configured with WSS protocol for Replit environment
- Server binds to 0.0.0.0:5000 (only non-firewalled port)
- Full-stack architecture with PostgreSQL database
- Background job queues for email, analytics, notifications, and data processing
- Multi-tenant authentication (can be enabled with Supabase Owner credentials)

**Quick Start:**
1. **Create PostgreSQL Database** (Required for full functionality):
   - Go to Tools → Database in Replit
   - Click "Create PostgreSQL Database"
   - Wait 30-60 seconds for creation
   - Run `npm run db:push` to initialize schema
2. The application is already running on port 5000
3. Access it via the Webview in Replit
4. Login with default credentials: admin@empresa.com / 123456
5. Configure integrations via the settings page as needed

**Deployment:**
- Type: VM (persistent server with background jobs)
- Build: `npm run build`
- Run: `npm start` (production mode)
- Ready to deploy via Replit's Deploy button

**Architecture:**
- Express.js backend serving API routes (`/api/*`, `/auth/*`)
- PostgreSQL database with Drizzle ORM
- React frontend with Vite (dev) or static files (production)
- Background job system for async tasks
- Optional integrations: Supabase, Pluggy, Google Calendar, Sentry

## Overview
ExecutiveAI Pro is a SaaS platform providing businesses with a comprehensive CRM/Management system and a Billing Platform. It offers business analysis, client management, financial tracking, and automation. Key features include an executive dashboard, Google Calendar sync, a Notion-style workspace, secure JWT authentication with multi-tenancy, and Open Banking integration via Pluggy.ai. The platform aims for a zero-credit setup and export for Replit users, ensuring immediate functionality without external services through fallbacks.

## User Preferences
I prefer iterative development, so please ask before making major architectural changes or decisions. I appreciate clear and concise communication. When providing explanations, focus on the "why" behind a decision, not just the "what." I prefer to use direct shell commands for setup rather than relying on automated agent setups in platforms like Replit. Ensure that any credentials or sensitive information are handled securely and configured directly within the application's interface, rather than hardcoding or using platform-specific secret management that might hinder portability. Do not make changes to the `.git` folder or attempt to fix `git index.lock` issues without explicit instructions.

## System Architecture
The platform integrates two core systems:
1.  **ExecutiveAI Pro (CRM/Management):** Features an executive dashboard, Google Calendar synchronization, a Notion-style workspace, and JWT-based multi-tenant authentication.
2.  **Plataforma de Faturamento (Billing Platform):** Integrates with Pluggy.ai for Open Banking, offering financial dashboards, expense analysis, and a dual-write mechanism for attachment uploads.

**Technical Implementations and Design:**
*   **UI/UX:** React-based frontend (`src/`), premium dark theme with consistent dark header backgrounds and the Nexus logo. Implemented as a Progressive Web App (PWA) for installability and offline support.
*   **Platform Architecture:** Professional separation between Desktop and Mobile platforms (`src/platforms/`):
    - **Desktop** (`src/platforms/desktop/`): Desktop-optimized with horizontal header navigation, wide layouts, mouse/keyboard interactions
    - **Mobile** (`src/platforms/mobile/`): Touch-first design with bottom navigation, compact layouts, safe areas for notch devices
    - **Shared** (`src/platforms/shared/`): Common hooks (usePlatform), components, and utilities
    - **PlatformRouter**: Intelligent router that automatically detects platform and renders appropriate app
    - 📚 **[ARQUITETURA_DESKTOP_MOBILE.md](ARQUITETURA_DESKTOP_MOBILE.md)** - Documentação completa da arquitetura Desktop/Mobile
*   **Frontend-Only Architecture:** This is a client-side SPA. Backend services (if needed) would be external APIs.
*   **Module Bundler:** Vite for development with HMR configured for Replit.
*   **Onboarding:** Interactive tour system using `react-joyride` with dark/gold styling.
*   **External Services (Optional):** The app can integrate with external services like Supabase, Pluggy.ai, Google Calendar, Sentry, Firebase, etc., when configured.

## External Dependencies (Optional)
The following external services can be integrated when configured:
*   **Supabase:** Backend database and storage.
*   **Pluggy.ai:** Open Banking API integration.
*   **Google Calendar API:** Event synchronization.
*   **Sentry:** Error tracking and monitoring.
*   **Firebase:** Cloud messaging for notifications.
*   **Other APIs:** The frontend can connect to any external APIs as needed.