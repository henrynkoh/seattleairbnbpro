class CreateCoHostingTips < ActiveRecord::Migration[7.1]
  def change
    create_table :co_hosting_tips do |t|
      t.string :topic, null: false
      t.string :neighborhood
      t.text :strategy
      t.text :case_study
      t.string :sentiment
      t.string :source_url

      t.timestamps
    end
    add_index :co_hosting_tips, :topic, unique: true
    add_index :co_hosting_tips, :neighborhood
  end
end
