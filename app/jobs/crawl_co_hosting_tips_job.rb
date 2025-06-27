class CrawlCoHostingTipsJob < ApplicationJob
  queue_as :default

  def perform
    co_hosting_tips = CoHostingCrawler.new.crawl
    co_hosting_tips.each do |tip|
      AnalyzeCoHostingTipsJob.perform_later(CoHostingTip.find_by(topic: tip[:topic]).id)
    end
  end
end 