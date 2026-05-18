class CreateShipments < ActiveRecord::Migration[8.1]
  def change
    create_table :shipments do |t|
      t.references :user, null: false, foreign_key: true
      t.string :ident
      t.string :tracking_code
      t.float :weight
      t.float :length
      t.float :height
      t.float :width
      t.string :product
      t.integer :no_of_products
      t.string :origin
      t.string :destination
      t.datetime :etd
      t.datetime :eta
      t.string :service_level
      t.float :quotation
      t.string :status
      t.float :cbm

      t.timestamps
    end
  end
end
