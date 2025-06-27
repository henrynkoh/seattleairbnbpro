# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_06_27_142238) do
  create_table "co_hosting_tips", force: :cascade do |t|
    t.string "topic", null: false
    t.string "neighborhood"
    t.text "strategy"
    t.text "case_study"
    t.string "sentiment"
    t.string "source_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["neighborhood"], name: "index_co_hosting_tips_on_neighborhood"
    t.index ["topic"], name: "index_co_hosting_tips_on_topic", unique: true
  end

  create_table "videos", force: :cascade do |t|
    t.integer "co_hosting_tip_id", null: false
    t.string "script", null: false
    t.string "video_path"
    t.string "thumbnail_path"
    t.string "youtube_id"
    t.string "status", default: "pending", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["co_hosting_tip_id"], name: "index_videos_on_co_hosting_tip_id"
    t.index ["status"], name: "index_videos_on_status"
    t.index ["youtube_id"], name: "index_videos_on_youtube_id", unique: true
  end

  add_foreign_key "videos", "co_hosting_tips"
end
