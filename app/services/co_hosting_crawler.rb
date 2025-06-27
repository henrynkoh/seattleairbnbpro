require 'nokogiri'
require 'httparty'

class CoHostingCrawler
  def crawl
    co_hosting_tips = crawl_craigslist_and_news
    co_hosting_tips.each do |tip|
      CoHostingTip.create!(
        topic: tip[:topic],
        neighborhood: tip[:neighborhood],
        source_url: tip[:source_url]
      ) unless CoHostingTip.exists?(topic: tip[:topic])
    end
  rescue StandardError => e
    Rails.logger.error("Co-hosting crawling failed: #{e.message}")
  end

  private

  def crawl_craigslist_and_news
    # Placeholder: Scrape Craigslist (Seattle rentals, 3+ weeks), Airbnb/VRBO, NewsAPI
    # Simulated data for MVP
    [
      {
        topic: 'Long-Term Lease Negotiation',
        neighborhood: 'Capitol Hill',
        source_url: 'https://seattle.craigslist.org'
      },
      {
        topic: 'Airbnb Pricing Strategy',
        neighborhood: 'Ballard',
        source_url: 'https://www.airbnb.com'
      }
    ]
  end
end 