# Notify Push Service

A Ruby on Rails microservice for handling push notifications within the Notify app ecosystem.

## Overview

This service provides a REST API for sending push notifications to mobile devices using phone numbers as identifiers. It validates notification data, stores notification records, and integrates with push notification providers.

## Features

- **Push Notification API**: Send notifications via REST endpoint
- **Phone Number Validation**: E.164 format validation for international phone numbers
- **Message Validation**: Title and content length limits with validation
- **Health Check**: Built-in health check endpoint for monitoring
- **Docker Support**: Ready for containerized deployment

## API Endpoints

### Send Notification
```
POST /send
```

**Request Body:**
```json
{
  "notification": {
    "phone_number": "+1234567890",
    "title": "Notification Title",
    "content": "Notification content message"
  }
}
```

**Response:**
```json
{
  "message": "Notification Push sent successfully"
}
```

### Health Check
```
GET /up
```

Returns `200` if the service is healthy, `500` otherwise.

## Requirements

- **Ruby**: 3.2.2
- **Rails**: 7.1.6
- **Database**: PostgreSQL
- **Server**: Puma

## Getting Started

### Prerequisites

Make sure you have the following installed:
- Ruby 3.2.2
- PostgreSQL
- Bundler

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd notify_push_service
```

2. Install dependencies:
```bash
bundle install
```

3. Set up the database:
```bash
rails db:create
rails db:migrate
```

4. Start the server:
```bash
rails server
```

The service will be available at `http://localhost:3004`.

### Docker Deployment

Build and run using Docker:

```bash
# Build the image
docker build -t notify-push-service .

# Run the container
docker run -p 3004:3004 notify-push-service
```

## Testing

Run the test suite using RSpec:

```bash
# Run all tests
bundle exec rspec

# Run with coverage
bundle exec rspec --format documentation
```

## Configuration

### Environment Variables

The service can be configured using the following environment variables:

- `DATABASE_URL`: PostgreSQL connection string
- `RAILS_ENV`: Environment (development, test, production)
- `PORT`: Server port (default: 3004)

### Database Configuration

Database settings are configured in `config/database.yml`. For production, set the `DATABASE_URL` environment variable.

## Validation Rules

### Phone Numbers
- Must be in E.164 format (e.g., `+1234567890`)
- Required field
- Must be 10-15 digits after the `+`

### Notification Content
- **Title**: Required, maximum 100 characters
- **Content**: Required, maximum 200 characters

## Development

### Code Quality

The project uses RuboCop for code style enforcement:

```bash
# Check code style
bundle exec rubocop

# Auto-fix issues
bundle exec rubocop -a
```

### Project Structure

```
app/
├── controllers/          # API controllers
├── models/              # Data models and validations
├── jobs/                # Background jobs
└── channels/            # WebSocket channels

config/                  # Application configuration
db/                     # Database migrations and schema
spec/                   # Test files
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Run tests (`bundle exec rspec`)
5. Run RuboCop (`bundle exec rubocop`)
6. Commit your changes (`git commit -am 'Add amazing feature'`)
7. Push to the branch (`git push origin feature/amazing-feature`)
8. Open a Pull Request

## License

This project is part of the Notify app ecosystem.
