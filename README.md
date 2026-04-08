# Gator

Gator is a command-line RSS feed aggregator built with Go and PostgreSQL. It lets you register users, add RSS feeds, follow them, and browse collected posts — all from the terminal.

## Prerequisites

- **Go 1.25+** — [go.dev/dl](https://go.dev/dl/)
- **PostgreSQL** — [postgresql.org/download](https://www.postgresql.org/download/)
- **Goose** (for database migrations) — install with `go install github.com/pressly/goose/v3/cmd/goose@latest`

## Installation

```bash
go install github.com/akashresides/gator@latest
```

This compiles a `gator` binary and places it in your `$GOPATH/bin`. Make sure `$GOPATH/bin` is in your system `PATH`.

Alternatively, clone the repo and build manually:

```bash
git clone https://github.com/akashresides/gator.git
cd gator
go build -o gator .
```

## Setup

### 1. Create the database

```bash
createdb gator
```

### 2. Run migrations

```bash
goose postgres "postgres://postgres@localhost:5432/gator?sslmode=disable" up
```

### 3. Create the config file

Create `~/.gatorconfig.json` with your database connection string:

```json
{
  "db_url": "postgres://postgres@localhost:5432/gator?sslmode=disable",
  "current_user_name": ""
}
```

The `current_user_name` field is managed automatically when you register or log in.

## Usage

### Register and log in

```bash
gator register alice     # create a new user
gator login alice        # switch to an existing user
gator users              # list all users (current user marked with *)
```

### Add and follow feeds

```bash
gator addfeed "Hacker News" "https://hnrss.org/frontpage"
gator follow "https://hnrss.org/frontpage"
gator feeds               # list all feeds
gator following           # list feeds you follow
gator unfollow "https://hnrss.org/frontpage"
```

### Collect and read posts

Start the aggregator in a separate terminal (it runs continuously):

```bash
gator agg 5m              # collect feeds every 5 minutes
```

Then browse posts in another terminal:

```bash
gator browse              # show 2 most recent posts
gator browse 10           # show 10 most recent posts
```

### Reset the database

```bash
gator reset               # delete all users (and their data)
```

## Commands

| Command | Arguments | Description |
|---|---|---|
| `register` | `<username>` | Create a new user and log in |
| `login` | `<username>` | Log in as an existing user |
| `users` | | List all users |
| `reset` | | Delete all users from the database |
| `addfeed` | `<name> <url>` | Add a new RSS feed (requires login) |
| `feeds` | | List all feeds with their URLs and owners |
| `follow` | `<url>` | Follow an existing feed (requires login) |
| `following` | | List feeds the current user follows (requires login) |
| `unfollow` | `<url>` | Unfollow a feed (requires login) |
| `agg` | `<interval>` | Start collecting feeds (e.g., `1m`, `5m`, `1h`) |
| `browse` | `[limit]` | Browse recent posts (default: 2, requires login) |

## Configuration

The config file is located at `~/.gatorconfig.json` and contains:

| Field | Description |
|---|---|
| `db_url` | PostgreSQL connection string |
| `current_user_name` | Currently logged-in user (set automatically) |

## Project structure

```
.
├── main.go               # CLI entry point and command routing
├── internal/
│   ├── config/           # Config file loading and management
│   ├── database/         # sqlc-generated database queries
│   ├── rss/              # RSS feed fetching and parsing
│   └── state/            # Application state management
├── sql/
│   ├── schema/           # Goose migration files
│   └── queries/          # sqlc query definitions
├── go.mod
└── go.sum
```
