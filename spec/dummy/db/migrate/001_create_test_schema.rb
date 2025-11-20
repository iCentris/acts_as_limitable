class CreateTestSchema < ActiveRecord::Migration[5.0]
  def change
    create_table :limit_definitions do |t|
      t.string :aspect, limit: 50, default: "default"
      t.string :role, limit: 50, default: "default"
      t.string :interval_expression, limit: 50
      t.integer :interval_seconds
      t.integer :allowance
      t.datetime :created_at
      t.datetime :updated_at
    end

    add_index :limit_definitions, [:aspect, :role], name: "index_limit_definitions_on_aspect_and_role"

    create_table :users do |t|
      t.string :name
      t.string :role
    end

    create_table :limitable_models do |t|
      t.integer :user_id
      t.timestamps
    end

    create_table :method_configured_limited_models do |t|
      t.integer :user_id
      t.timestamps
    end
  end
end
