class Shipment < ApplicationRecord
  UNIT_CBM = 167

  SL1_RATES = {
    "Australia" => 30,
    "Singapore/Taiwan/China" => 25,
    "America" => 20,
    "Europe" => 15
  }.freeze

  SL2_RATES = {
    "Australia" => 15,
    "Singapore/Taiwan/China" => 12.50,
    "America" => 10,
    "Europe" => 7.5
  }.freeze

  SL3_RATES = {
    "Australia" => 15,
    "Singapore/Taiwan/China" => 12.50,
    "America" => 10,
    "Europe" => 7.5
  }.freeze

  belongs_to :user

  validates :weight, :length, :height, :width, :no_of_products, presence: true, numericality: { greater_than: 0 }
  validates :origin, :destination, :service_level, presence: true
  validates :product, presence: true

  before_save :calculate_cbm_and_quotation

  private

  def calculate_cbm_and_quotation
    self.tracking_code ||= SecureRandom.alphanumeric(10).upcase
    
    # Convert cm to meters
    len = length / 100.0
    wid = width / 100.0
    hei = height / 100.0
    
    # Calculate volume
    volume = len * wid * hei
    total_volume = no_of_products * volume
    
    # Calculate taxable weight
    taxable_weight = total_volume * UNIT_CBM
    
    # Use the greater of actual weight or volumetric weight
    chargeable_weight = [ taxable_weight, weight ].max
    
    # Calculate quotation
    self.quotation = calculate_quotation(chargeable_weight, origin, service_level)
    self.cbm = total_volume
    self.status ||= "pending"
  end

  def calculate_quotation(weight, origin, service_level)
    rates = case service_level
            when "SL1" then SL1_RATES
            when "SL2" then SL2_RATES
            when "SL3" then SL3_RATES
            else SL2_RATES
            end

    rate = rates[origin] || 0
    weight * rate
  end
end
