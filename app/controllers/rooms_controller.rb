class RoomsController < ApplicationController
  before_action :find_room, only: [:show]

  def index
    @rooms = Room.all
  end
  def show
    @booking = Booking.new
  end

  private

  def find_room
    @room = Room.find(params[:id])
  end
end
