require 'httparty'

class CoHostingAnalyzer
  def analyze(co_hosting_tip)
    strategy = generate_strategy(co_hosting_tip.topic, co_hosting_tip.neighborhood)
    case_study = generate_case_study(co_hosting_tip.neighborhood)
    sentiment = analyze_sentiment(co_hosting_tip.source_url)
    co_hosting_tip.update!(
      strategy: strategy,
      case_study: case_study,
      sentiment: sentiment
    )
  rescue StandardError => e
    Rails.logger.error("Co-hosting analysis failed: #{e.message}")
  end

  private

  def generate_strategy(topic, neighborhood)
    # Simplified: Hardcoded strategies for MVP
    case topic
    when 'Long-Term Lease Negotiation'
      "Negotiate 30% below market for rentals in #{neighborhood}."
    when 'Airbnb Pricing Strategy'
      "Price 20% below competitors in #{neighborhood} to boost bookings."
    else
      "Optimize co-hosting with #{topic} in #{neighborhood}."
    end
  end

  def generate_case_study(neighborhood)
    # Simplified: Hypothetical cases
    case neighborhood
    when 'Capitol Hill'
      "Co-host secures $2K/month lease, earns $5K on Airbnb."
    when 'Ballard'
      "Host boosts bookings with dynamic pricing, earns 30% profit."
    else
      "#{neighborhood} co-host thrives with strategic leasing."
    end
  end

  def analyze_sentiment(source_url)
    response = HTTParty.get(
      "https://newsapi.org/v2/everything?q=airbnb+seattle&apiKey=#{ENV['NEWSAPI_KEY']}",
      timeout: 10
    )
    content = response['articles']&.first&.[]('description') || ''
    keywords = { 'profit' => 1, 'success' => 1, 'regulation' => -1, 'ban' => -1 }
    score = keywords.sum { |k, v| content.downcase.include?(k) ? v : 0 }
    score >= 0 ? 'positive' : 'negative'
  rescue
    'positive' # Default to positive if API fails
  end
end 