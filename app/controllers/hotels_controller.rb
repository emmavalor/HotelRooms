class HotelsController < ApplicationController
  before_action :find_hotel, only: [:show]
  def index
    @hotels = Hotel.all
  end

  def show
  end

  private

  def find_hotel
    @hotel = Hotel.find(params[:id])
  end
end
