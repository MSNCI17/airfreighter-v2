class DashboardController < ApplicationController
  before_action :get_airports

  def index
    @title = 'AirFreighter Homepage'
    if check_params(params)
      search(params)
    end
  end

  def search
    # FlightXML API integration will be added later
    # For now, just set up the structure
    if params[:start_date].present? && params[:origin].present? && params[:destination].present?
      begin
        start_date = Date.strptime(params[:start_date], '%m/%d/%Y')
        end_date = start_date + 10.days
        start_date_unix = start_date.to_time.to_i
        end_date_unix = end_date.to_time.to_i
        
        # TODO: Implement FlightXML API call
        # test = FlightXML2REST.new(Rails.application.credentials.flightaware_api_user, Rails.application.credentials.flightaware_api_key)
        # result = test.AirlineFlightSchedules(AirlineFlightSchedulesRequest.new('', params[:destination], end_date_unix, nil, 15, 0, params[:origin], start_date_unix))
        # @flights = result.airlineFlightSchedulesResult.data
        
        @flights = []
      rescue => e
        flash[:alert] = "Error searching flights: #{e.message}"
        @flights = []
      end
    end
  end

  private

  def check_params(params)
    params[:destination].present? || params[:origin].present? || params[:start_date].present?
  end

  def get_airports
    @airports = []
    airports = Airports.all

    airports.each do |airport|
      @airports << { name: "#{airport.name} - #{airport.city} - #{airport.country}", iata: airport.icao }
    end
  end
end

# Made with Bob
