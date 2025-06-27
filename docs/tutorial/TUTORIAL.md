# Seattle Airbnb Pro - Step-by-Step Tutorial

## Introduction
This tutorial will guide you through setting up and using the Seattle Airbnb Pro system for automated YouTube Shorts creation. We'll cover everything from initial setup to advanced features.

## Part 1: Initial Setup (2 hours)

### 1.1 Environment Setup (30 minutes)
```bash
# Install Homebrew (macOS)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install required packages
brew install ruby python node ffmpeg redis

# Install rbenv for Ruby version management
brew install rbenv
rbenv install 3.2.2
rbenv global 3.2.2

# Install Python dependencies
pip install moviepy gTTS requests pillow numpy pandas

# Verify installations
ruby -v
python --version
node --version
ffmpeg -version
redis-cli ping
```

### 1.2 Project Setup (30 minutes)
```bash
# Clone repository
git clone https://github.com/yourusername/seattleairbnbpro.git
cd seattleairbnbpro

# Install project dependencies
bundle install
yarn install

# Setup database
rails db:create db:migrate db:seed
```

### 1.3 API Configuration (1 hour)
1. NewsAPI Setup
   - Visit newsapi.org
   - Create account
   - Generate API key
   - Add to .env file

2. Pexels API Setup
   - Register at pexels.com/api
   - Get API key
   - Configure in .env

3. YouTube API Setup
   - Create Google Cloud project
   - Enable YouTube Data API
   - Create service account
   - Download credentials
   - Add to .env

## Part 2: Basic Usage (2 hours)

### 2.1 Dashboard Navigation (30 minutes)
1. Access dashboard
   ```bash
   rails server
   # Visit http://localhost:3000
   ```

2. Explore sections:
   - Property listings
   - Content pipeline
   - Analytics
   - Settings

### 2.2 Creating Your First Video (1 hour)
1. Manual content creation:
   ```ruby
   # Rails console
   rails console

   # Create co-hosting tip
   tip = CoHostingTip.create!(
     topic: "Capitol Hill Rentals",
     neighborhood: "Capitol Hill",
     source_url: "https://example.com"
   )

   # Analyze and generate content
   AnalyzeCoHostingTipsJob.perform_now(tip.id)
   ```

2. Review generated content:
   - Check script
   - Preview video
   - Approve for publishing

### 2.3 Automated Workflow (30 minutes)
1. Configure Sidekiq:
   ```bash
   # Start Sidekiq
   bundle exec sidekiq

   # Monitor jobs
   # Visit http://localhost:3000/sidekiq
   ```

2. Schedule crawling:
   - Edit config/sidekiq.yml
   - Set preferred timing
   - Monitor results

## Part 3: Advanced Features (3 hours)

### 3.1 Custom Video Templates (1 hour)
1. Create template:
   ```python
   # templates/custom_template.py
   from moviepy.editor import *

   def create_video(text, background, audio):
       # Custom video creation logic
       video = VideoFileClip(background)
       # Add effects
       return final_video
   ```

2. Configure template:
   ```ruby
   # config/initializers/video_templates.rb
   VIDEO_TEMPLATES = {
     standard: 'templates/standard.py',
     custom: 'templates/custom_template.py'
   }
   ```

### 3.2 Advanced Analytics (1 hour)
1. Setup tracking:
   ```ruby
   # config/initializers/analytics.rb
   ANALYTICS_CONFIG = {
     tracking_enabled: true,
     metrics: [:views, :engagement, :revenue],
     reporting_interval: 1.day
   }
   ```

2. Create custom reports:
   ```ruby
   # app/services/analytics_reporter.rb
   class AnalyticsReporter
     def generate_report
       # Custom reporting logic
     end
   end
   ```

### 3.3 API Integration (1 hour)
1. Create API endpoints:
   ```ruby
   # config/routes.rb
   namespace :api do
     resources :co_hosting_tips
     resources :videos
   end
   ```

2. Implement controllers:
   ```ruby
   # app/controllers/api/co_hosting_tips_controller.rb
   class Api::CoHostingTipsController < ApplicationController
     def index
       # API logic
     end
   end
   ```

## Part 4: Optimization (2 hours)

### 4.1 Performance Tuning (45 minutes)
1. Database optimization:
   ```ruby
   # Add indexes
   add_index :videos, :status
   add_index :co_hosting_tips, :neighborhood

   # Configure caching
   Rails.application.configure do
     config.cache_store = :redis_store
   end
   ```

2. Background job optimization:
   ```ruby
   # config/sidekiq.yml
   :concurrency: 5
   :queues:
     - critical
     - default
     - low
   ```

### 4.2 Content Optimization (45 minutes)
1. SEO improvements:
   ```ruby
   # app/services/seo_optimizer.rb
   class SeoOptimizer
     def optimize_title(title)
       # Title optimization logic
     end

     def generate_tags(content)
       # Tag generation logic
     end
   end
   ```

2. Video quality settings:
   ```python
   # video_settings.py
   VIDEO_SETTINGS = {
     'resolution': '1080x1920',
     'fps': 30,
     'bitrate': '2M'
   }
   ```

### 4.3 Monitoring Setup (30 minutes)
1. Error tracking:
   ```ruby
   # config/initializers/sentry.rb
   Sentry.init do |config|
     config.dsn = ENV['SENTRY_DSN']
   end
   ```

2. Performance monitoring:
   ```ruby
   # config/initializers/skylight.rb
   Skylight.configure do |config|
     config.authentication = ENV['SKYLIGHT_AUTH_TOKEN']
   end
   ```

## Part 5: Maintenance (1 hour)

### 5.1 Backup Procedures (30 minutes)
1. Database backup:
   ```bash
   # Automated backup script
   #!/bin/bash
   pg_dump seattleairbnbpro_production > backup.sql
   aws s3 cp backup.sql s3://backups/
   ```

2. Content backup:
   ```ruby
   # app/services/backup_service.rb
   class BackupService
     def backup_videos
       # Video backup logic
     end
   end
   ```

### 5.2 Update Procedures (30 minutes)
1. System updates:
   ```bash
   # Update script
   git pull origin main
   bundle install
   rails db:migrate
   rails assets:precompile
   ```

2. Content updates:
   ```ruby
   # app/services/content_updater.rb
   class ContentUpdater
     def refresh_content
       # Content update logic
     end
   end
   ```

## Part 6: Troubleshooting Guide (1 hour)

### 6.1 Common Issues (30 minutes)
1. API Issues:
   ```ruby
   # app/services/api_checker.rb
   class ApiChecker
     def check_api_health
       # API health check logic
     end
   end
   ```

2. Video Processing Issues:
   ```python
   # debug_video.py
   def diagnose_video_issues(video_path):
       # Diagnostic logic
       return issues
   ```

### 6.2 Recovery Procedures (30 minutes)
1. Data recovery:
   ```ruby
   # app/services/recovery_service.rb
   class RecoveryService
     def recover_failed_jobs
       # Job recovery logic
     end
   end
   ```

2. System recovery:
   ```bash
   # Recovery script
   rails db:rollback
   rails db:migrate
   rails cache:clear
   ```

## Conclusion
Congratulations! You've completed the comprehensive tutorial for Seattle Airbnb Pro. You should now be able to:
- Set up and configure the system
- Create and manage content
- Monitor performance
- Handle maintenance
- Troubleshoot issues

## Next Steps
1. Join our community
2. Contribute to development
3. Share your success stories
4. Explore advanced features 