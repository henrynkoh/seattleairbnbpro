class GenerateScriptJob < ApplicationJob
  queue_as :default

  def perform(co_hosting_tip_id)
    co_hosting_tip = CoHostingTip.find(co_hosting_tip_id)
    video = ScriptGenerator.new.generate(co_hosting_tip)
    ProduceVideoJob.perform_later(video.id)
  end
end 