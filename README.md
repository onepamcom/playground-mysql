# OnePAM Playground — MySQL

MySQL 8.0 sandbox with sample data for the [OnePAM](https://onepam.com) playground.

Isolated database target for testing query logging, credential rotation, just-in-time access provisioning, and SQL-level policy enforcement.

## Quick start

```bash
docker build -t onepam/playground-mysql .
docker run -d --name playground-mysql \
  -e MYSQL_USER=demo \
  -e MYSQL_PASSWORD=demo \
  -e MYSQL_DATABASE=playground \
  -e MYSQL_ROOT_PASSWORD=playground-root-reset-hourly \
  -p 13306:3306 \
  onepam/playground-mysql
```

Connect with `mysql -h 127.0.0.1 -P 13306 -u demo -p playground`.

## What's inside

| File | Purpose |
|------|---------|
| `Dockerfile` | MySQL 8.0 image with embedded init script |
| `init.sql` | Sample schema: `departments`, `employees`, and a `team_directory` view |

## Sample data

The `init.sql` script creates:
- **departments** — 5 departments (Engineering, Product, Design, Sales, HR)
- **employees** — 10 employees with roles and hire dates
- **team_directory** — convenience view joining employees and departments

## Configuration

| Variable | Default | Description |
|----------|---------|-------------|
| `MYSQL_USER` | `demo` | Application database user |
| `MYSQL_PASSWORD` | `demo` | Application database password |
| `MYSQL_DATABASE` | `playground` | Default database name |
| `MYSQL_ROOT_PASSWORD` | `playground-root-reset-hourly` | Root password |

## License

Proprietary — [OnePAM](https://onepam.com)
