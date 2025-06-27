# Seattle Airbnb Pro - YouTube Shorts Automation

Automates the creation and publishing of YouTube Shorts focused on Airbnb co-hosting tips for Seattle properties.

## Features

- Crawls Craigslist for long-term rental opportunities (3+ weeks listed)
- Analyzes Airbnb/VRBO pricing data
- Generates co-hosting strategies and case studies
- Produces 30-second Shorts with:
  - Text-to-speech narration
  - Stock video backgrounds
  - Dynamic charts
  - Professional overlays
- Automated YouTube upload with SEO optimization

## Tech Stack

- Ruby on Rails 7.1
- SQLite (database)
- Sidekiq (background jobs)
- MoviePy (video editing)
- gTTS (text-to-speech)
- YouTube Data API v3
- Pexels API (stock videos)

## Setup

1. Install dependencies:
   ```bash
   # Install Ruby 3.2.2
   rbenv install 3.2.2
   rbenv global 3.2.2

   # Install Python
   brew install python

   # Clone repository
   git clone https://github.com/yourusername/seattleairbnbpro.git
   cd seattleairbnbpro
   ```

2. Configure environment variables:
   ```bash
   cp .env.example .env
   # Add your API keys:
   # - NEWSAPI_KEY
   # - PEXELS_API_KEY
   # - GOOGLE_CREDENTIALS (YouTube API service account JSON)
   ```

3. Run setup script:
   ```bash
   ./scripts/setup.sh
   ```

4. Start services:
   ```bash
   # Start Rails server
   rails server

   # Start Sidekiq
   bundle exec sidekiq
   ```

5. Visit dashboard:
   - Main dashboard: http://localhost:3000
   - Sidekiq dashboard: http://localhost:3000/sidekiq

## Workflow

1. Crawler runs daily at 6 AM (Mon-Fri)
2. Analyzes rental data and generates strategies
3. Creates video script
4. Produces video with MoviePy
5. Uploads to YouTube as Shorts

## Development

- Models:
  - `CoHostingTip`: Stores rental data and strategies
  - `Video`: Manages video production pipeline

- Services:
  - `CoHostingCrawler`: Scrapes rental data
  - `CoHostingAnalyzer`: Generates strategies
  - `ScriptGenerator`: Creates video scripts
  - `VideoProducer`: Produces videos
  - `YouTubeUploader`: Handles YouTube upload

- Background Jobs:
  - `CrawlCoHostingTipsJob`
  - `AnalyzeCoHostingTipsJob`
  - `GenerateScriptJob`
  - `ProduceVideoJob`
  - `UploadVideoJob`

## Contributing

1. Fork repository
2. Create feature branch
3. Commit changes
4. Push to branch
5. Create pull request

## License

MIT License

## Author

Your Name
