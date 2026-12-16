class BookingsController < ApplicationController
  before_action :find_room, :params_booking, only: [:create]
  def create
    @booking = @room.bookings.new(
      starts_at: @dates[0],
      ends_at: @dates[1],
      user: current_user
    )

    if @booking.save
      redirect_to room_path(@room), notice: "Réservation effectuée !"
    else
      redirect_to room_path(@room), alert: "Erreur lors de la réservation."
    end
  end

  private

  def find_room
    @room = Room.find(params[:room_id])
  end

  def params_booking
    @dates = params[:booking][:dates].split(" to ")
  end
end
