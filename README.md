# OpsHub - Multi-Tenant Operations Platform

A comprehensive Rails 7.2 application with multi-tenancy, real-time messaging, AI integration, and dynamic pricing capabilities.

## Prerequisites

- **Docker Desktop** (for PostgreSQL + Redis)
- **Ruby 3.3** (install from https://rubyinstaller.org/downloads/)
- **Node.js 18+** ✅ (already installed: v24.2.0)
- **Yarn** ✅ (already installed: 1.22.22)

## Quick Setup

### 1. Install Ruby (Manual Step Required)

Since Ruby is not currently installed, please:

1. Download Ruby 3.3 with DevKit from: https://rubyinstaller.org/downloads/
2. Run the installer and follow the setup wizard
3. After installation, open a new terminal and verify: `ruby -v`

### 2. Install Rails and Dependencies

```powershell
cd c:\Users\AihamAlhawar\Agency\opshub
gem install rails -v "~>7.2"
bundle install
```

### 3. Database Setup

The Docker containers are already running with PostgreSQL and Redis.

```powershell
# Create and migrate database
bundle exec rails db:create db:migrate

# Load demo data
bundle exec rails db:seed
```

### 4. Start the Development Server

```powershell
# Option 1: Using Foreman (recommended)
gem install foreman
bundle exec foreman start -f Procfile.dev

# Option 2: Manual start (two separate terminals)
# Terminal 1: Rails server
bundle exec rails server

# Terminal 2: Sidekiq worker
bundle exec sidekiq -C config/sidekiq.yml
```

## Project Structure

```
opshub/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   └── webhooks/
│   │       └── whatsapp_controller.rb
│   └── models/
│       ├── account.rb          # Multi-tenant accounts
│       ├── user.rb             # Devise authentication
│       ├── provider.rb         # Communication providers
│       ├── conversation.rb     # Chat conversations
│       ├── message.rb          # Individual messages
│       ├── service_item.rb     # Billable services
│       ├── price_rule.rb       # Dynamic pricing
│       └── embedding.rb        # Vector embeddings
├── config/
│   ├── initializers/
│   │   ├── sidekiq.rb         # Background jobs
│   │   ├── dotenv.rb          # Environment variables
│   │   └── rack_attack.rb     # Rate limiting
│   └── routes.rb              # API routes + Sidekiq UI
├── db/
│   ├── migrate/               # Database migrations
│   └── seeds.rb              # Demo data
├── docker-compose.yml        # PostgreSQL + Redis
├── Gemfile                   # Ruby dependencies
├── .env                      # Environment variables
└── Procfile.dev             # Development processes
```

## Features Implemented

### ✅ Core Infrastructure
- PostgreSQL 16 with pgvector extension
- Redis for caching and job queues
- Sidekiq for background processing
- Multi-tenant architecture with Account model

### ✅ Authentication & Authorization
- Devise for user authentication
- Pundit for authorization (gem included)
- Account-based user segregation

### ✅ Communication Platform
- WhatsApp webhook endpoint (`/webhooks/whatsapp`)
- Conversation and Message models with AASM state machine
- Support for multiple communication channels

### ✅ Service Management
- Dynamic service items with pricing
- Configurable price rules with JSON conditions
- Multi-currency support

### ✅ AI/ML Ready
- pgvector for semantic search and embeddings
- Embedding model for document storage
- Vector similarity search methods

### ✅ Developer Experience
- Rate limiting with Rack::Attack
- Environment variable management
- Development-friendly Procfile
- Sidekiq web UI at `/sidekiq`

## Default Credentials

- **Email**: admin@demo.local
- **Password**: Password123!
- **Sidekiq UI**: http://localhost:3000/sidekiq (development only)

## API Endpoints

- `POST /webhooks/whatsapp` - WhatsApp webhook receiver
- `GET /sidekiq` - Sidekiq job monitoring (dev only)
- Standard Devise routes for authentication

## Next Steps

After Ruby installation and `bundle install`:

1. **Configure WhatsApp**: Update Provider credentials in seeds.rb
2. **Add Authentication Views**: Generate Devise views if needed
3. **Implement Tenant Selection**: Add subdomain routing
4. **AI Integration**: Connect to OpenAI/Azure for embeddings
5. **Admin Interface**: Build management dashboard
6. **API Documentation**: Add Swagger/OpenAPI specs

## Production Considerations

- Set strong `RAILS_MASTER_KEY` in production
- Configure proper Redis/PostgreSQL credentials
- Set up SSL certificates
- Implement proper logging and monitoring
- Add comprehensive test suite

---

**Status**: Infrastructure and core models complete. Ready for Ruby installation and Rails commands.