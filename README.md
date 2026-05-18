# AirFreighter v2 - Air Cargo Management System

A modern Ruby on Rails application for managing air freight shipments with automatic quotation calculation, shipment tracking, and user management.

## Features

- 🔐 **User Authentication** - Secure sign-up and login with Devise
- 📦 **Shipment Management** - Create, view, edit, and delete shipments
- 💰 **Automatic Quotation** - Calculate freight costs based on weight, dimensions, and service levels
- 📊 **CBM Calculator** - Automatic volumetric weight calculation
- 🔍 **Flight Search** - Search for available flights (dashboard)
- 📍 **Shipment Tracking** - Track your cargo shipments
- 🎨 **Responsive Design** - Clean, professional UI that works on all devices

## Tech Stack

- **Ruby:** 4.0.3
- **Rails:** 8.1.3
- **Database:** SQLite3 (development), PostgreSQL ready for production
- **Authentication:** Devise
- **Frontend:** Turbo, Stimulus, CSS
- **Additional Gems:** HTTParty, Airports

## Prerequisites

Before you begin, ensure you have the following installed:

- Ruby 4.0.3 or higher
- Rails 8.1.3 or higher
- SQLite3
- Node.js (for asset compilation)
- Git

## Installation & Setup

### 1. Clone the Repository

```bash
git clone <your-repository-url>
cd airfreighter-v2
```

### 2. Install Dependencies

```bash
bundle install
```

### 3. Database Setup

Create and migrate the database:

```bash
rails db:create
rails db:migrate
```

Optional - Seed the database with sample data:

```bash
rails db:seed
```

### 4. Start the Server

```bash
rails server
```

Or use the shorthand:

```bash
rails s
```

The application will be available at: **http://localhost:3000**

## Usage

### First Time Setup

1. **Navigate to the application** in your browser: http://localhost:3000
2. **Sign Up** - Click "Sign up" and create a new account with:
   - First Name
   - Last Name
   - Email
   - Password
   - Company (optional)
   - Country Code (optional)
3. **Log In** - Use your credentials to access the dashboard

### Creating a Shipment

1. Click **"New Shipment"** in the navigation
2. Fill in the shipment details:
   - **Dimensions:** Length, Width, Height (in cm)
   - **Weight:** Total weight in kg
   - **Number of Products**
   - **Product Description**
   - **Origin:** Select from Australia, Singapore/Taiwan/China, America, or Europe
   - **Destination:** Currently Europe
   - **Service Level:** Choose SL1 (fastest), SL2 (standard), or SL3 (economy)
3. Click **"Request Quotation"**
4. The system automatically calculates:
   - CBM (Cubic Meter)
   - Volumetric Weight
   - Total Quotation based on service level

### Managing Shipments

- **View All Shipments:** Click "My Shipments" in the navigation
- **Edit Shipment:** Click "Manage Booking" for pending shipments
- **Confirm Booking:** Review details and click "Confirm" to activate
- **Track Shipment:** Click "Track Shipment" for active shipments
- **Delete Shipment:** Click "Destroy" to remove a shipment

### Service Levels & Pricing

The system uses different rates based on origin and service level:

**SL1 (Express):**
- Australia: $30/kg
- Singapore/Taiwan/China: $25/kg
- America: $20/kg
- Europe: $15/kg

**SL2 (Standard):**
- Australia: $15/kg
- Singapore/Taiwan/China: $12.50/kg
- America: $10/kg
- Europe: $7.50/kg

**SL3 (Economy):**
- Australia: $15/kg
- Singapore/Taiwan/China: $12.50/kg
- America: $10/kg
- Europe: $7.50/kg

## Project Structure

```
airfreighter-v2/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   ├── dashboard_controller.rb
│   │   └── shipments_controller.rb
│   ├── models/
│   │   ├── user.rb
│   │   └── shipment.rb
│   ├── views/
│   │   ├── dashboard/
│   │   ├── shipments/
│   │   ├── devise/
│   │   └── layouts/
│   └── assets/
│       ├── stylesheets/
│       └── images/
├── config/
│   ├── database.yml
│   ├── routes.rb
│   └── initializers/
├── db/
│   ├── migrate/
│   └── schema.rb
└── README.md
```

## Development

### Running Tests

```bash
rails test
```

### Console Access

```bash
rails console
```

### Database Commands

```bash
# Create database
rails db:create

# Run migrations
rails db:migrate

# Rollback last migration
rails db:rollback

# Reset database
rails db:reset

# Check migration status
rails db:migrate:status
```

### Routes

View all available routes:

```bash
rails routes
```

## Troubleshooting

### Server Won't Start

1. Check if another process is using port 3000:
   ```bash
   lsof -i :3000  # Mac/Linux
   netstat -ano | findstr :3000  # Windows
   ```
2. Kill the process or use a different port:
   ```bash
   rails s -p 3001
   ```

### Database Issues

If you encounter database errors:

```bash
rails db:drop
rails db:create
rails db:migrate
```

### Asset Issues

If styles aren't loading:

```bash
rails assets:precompile
```

## Deployment

### Preparing for Production

1. Update `config/database.yml` for production database (PostgreSQL recommended)
2. Set environment variables:
   ```bash
   RAILS_ENV=production
   SECRET_KEY_BASE=<your-secret-key>
   ```
3. Precompile assets:
   ```bash
   RAILS_ENV=production rails assets:precompile
   ```
4. Run migrations:
   ```bash
   RAILS_ENV=production rails db:migrate
   ```

### Deployment Platforms

- **Heroku:** Follow Heroku Rails deployment guide
- **Railway:** Connect GitHub repo and deploy
- **AWS/DigitalOcean:** Use Capistrano for deployment

## Future Enhancements

- [ ] FlightXML API integration for live flight tracking
- [ ] Email notifications for shipment updates
- [ ] PDF invoice generation
- [ ] Multi-currency support
- [ ] Admin dashboard
- [ ] Shipment history and analytics
- [ ] API endpoints for mobile app integration

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.

## Support

For issues, questions, or contributions, please open an issue on GitHub.

## Acknowledgments

- Built with Ruby on Rails
- Authentication powered by Devise
- Airport data from Airports gem
- Icons and design inspiration from modern web applications

---

**Version:** 2.0.0  
**Last Updated:** May 2026  
**Status:** Production Ready ✅
