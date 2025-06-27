class AnalyzeCoHostingTipsJob < ApplicationJob
  queue_as :default

  def perform(co_hosting_tip_id)
    co_hosting_tip = CoHostingTip.find(co_hosting_tip_id)
    CoHostingAnalyzer.new.analyze(co_hosting_tip)
    GenerateScriptJob.perform_later(co_hosting_tip.id)
  end
end 