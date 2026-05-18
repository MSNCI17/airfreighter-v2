class ShipmentsController < ApplicationController
  before_action :set_shipment, only: [:show, :edit, :update, :destroy, :track]

  # GET /shipments
  # GET /shipments.json
  def index
    @shipments = current_user.shipments
  end

  # GET /shipments/1
  # GET /shipments/1.json
  def show
  end

  # GET /shipments/new
  def new
    @shipment = Shipment.new
    
    # Pre-fill flight information if passed from dashboard
    if params[:flight_ident].present?
      @flight_ident = params[:flight_ident]
    end
    
    if params[:departure_time].present?
      @flight_departure_time = Time.at(params[:departure_time].to_i)
    end
  end

  # GET /shipments/1/edit
  def edit
  end

  # POST /shipments
  # POST /shipments.json
  def create
    @shipment = current_user.shipments.build(shipment_params)

    respond_to do |format|
      if @shipment.save
        format.html { redirect_to shipments_path, notice: 'Shipment was successfully created.' }
        format.json { render :show, status: :created, location: @shipment }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @shipment.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /shipments/1
  # PATCH/PUT /shipments/1.json
  def update
    respond_to do |format|
      if @shipment.update(shipment_params)
        format.html { redirect_to shipments_path, notice: 'Shipment was successfully updated.' }
        format.json { render :show, status: :ok, location: @shipment }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @shipment.errors, status: :unprocessable_entity }
      end
    end
  end

  # GET /shipments/1/track
  def track
    # FlightXML API integration will be added later
    # For now, just set up the structure
    if params[:departure].present? && params[:ident].present?
      begin
        # TODO: Implement FlightXML API call
        # test = FlightXML2REST.new(Rails.application.credentials.flightaware_api_user, Rails.application.credentials.flightaware_api_key)
        # departure = params[:departure].to_i
        # ident = params[:ident]
        # @flight_id = test.GetFlightID(GetFlightIDRequest.new(departure, ident))
        # if @flight_id.getFlightIDResult.present?
        #   @flight_info = test.FlightInfoEx(FlightInfoExRequest.new(1, @flight_id.getFlightIDResult, 0))
        # end
        
        @flight_info = nil
      rescue => e
        flash[:alert] = "Error tracking flight: #{e.message}"
        @flight_info = nil
      end
    end
  end

  # DELETE /shipments/1
  # DELETE /shipments/1.json
  def destroy
    @shipment.destroy
    respond_to do |format|
      format.html { redirect_to shipments_url, notice: 'Shipment was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_shipment
    @shipment = current_user.shipments.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def shipment_params
    params.require(:shipment).permit(
      :ident, :tracking_code, :weight, :length, :height, :width, 
      :product, :etd, :eta, :service_level, :quotation, :status, 
      :cbm, :origin, :destination, :no_of_products
    )
  end
end

# Made with Bob
