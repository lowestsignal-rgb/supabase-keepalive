# Supabase Keep Alive

A simple bash script that prevents Supabase projects from being paused due to inactivity.

## Usage

```bash
./keepalive.sh
```

Run it manually or set up a cron job to execute it periodically.

## How It Works

The script makes periodic requests to your Supabase project endpoints to keep them active and prevent automatic pausing on free-tier projects.

## Setup

1. Clone the repo
2. Make the script executable: `chmod +x keepalive.sh`
3. Configure rename the .env.example file to .env and switch the dummy variables for your own anon key and project url.
4. Run it or add to cron
