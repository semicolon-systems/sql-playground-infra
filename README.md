# SQL Playground Infrastructure

Docker Compose configuration and Terraform examples for deploying SQL Playground.

## Docker Compose (Local Development)

```bash
cd sql-playground-infra

# Build and start all services
docker-compose up -d

# Follow logs
docker-compose logs -f api

# Stop
docker-compose down

# Reset data
docker-compose down -v
```

Services:
- **PostgreSQL** (port 5432)
- **Redis** (port 6379)
- **API** (port 3000)
- **Web** (port 5173)

Access the app at http://localhost:5173

## Environment Variables

Create `.env` in this directory:

```bash
OPENAI_API_KEY=sk-your-key
LLM_PROVIDER=openai  # or "stub" for testing
```

## Terraform (Cloud Deployment)

Example Terraform snippets for provisioning infrastructure.

### AWS with RDS + ElastiCache

```bash
cd terraform/aws
terraform init
terraform plan
terraform apply
```

See `terraform/aws/main.tf` for configuration.

### Google Cloud with Cloud SQL + Memorystore

```bash
cd terraform/gcp
terraform init
terraform apply
```

### Managed Services

- **Neon** (Serverless Postgres): https://neon.tech
- **Supabase** (Postgres + Auth): https://supabase.com
- **PlanetScale** (MySQL): https://planetscale.com
- **Upstash** (Redis): https://upstash.com
- **Redis Cloud**: https://redis.com/cloud

Connection strings from these services work directly with the API.

## Kubernetes (Production)

For production deployments, see Helm charts in `deploy/helm/`.

## Database Migrations

```bash
# Using Docker
docker-compose exec api npx prisma migrate deploy

# Local (after npm install)
cd ../sql-playground-api
npx prisma migrate deploy
```

## Monitoring

Prometheus metrics available at `http://localhost:3000/v1/metrics`

## Health Checks

```bash
curl http://localhost:3000/health
```

## Production Checklist

- [ ] Set strong JWT_SECRET
- [ ] Enable HTTPS/TLS
- [ ] Configure CORS for your domain
- [ ] Set up database backups
- [ ] Enable Redis persistence
- [ ] Configure monitoring/alerting
- [ ] Set up log aggregation
- [ ] Use managed database services
- [ ] Enable rate limiting
- [ ] Configure API key authentication
