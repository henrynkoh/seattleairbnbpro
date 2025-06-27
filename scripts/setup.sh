#!/bin/bash

echo "Setting up Airbnb Co-Hosting Shorts project..."

# Install Ruby dependencies
bundle install

# Install Python dependencies
pip install moviepy gTTS requests

# Setup database
rails db:setup

# Create necessary directories
mkdir -p tmp/cache public/videos public/thumbnails

echo "Setup complete. Run 'rails server' to start the application." 