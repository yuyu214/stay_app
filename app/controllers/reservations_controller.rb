class ReservationsController < ApplicationController
  before_action :authenticate_user!

  def new
    @room = Room.find(params[:room_id])
    @reservation = Reservation.new
  end

 
 def confirm
  p params
  @reservation = current_user.reservations.build(reservation_params)
  @room = Room.find(params[:reservation][:room_id])
end

 
 
  def create
  @reservation = current_user.reservations.build(reservation_params)
  @room = Room.find(@reservation.room_id)

  unless @reservation.save
    p @reservation.errors.full_messages
  end

  if @reservation.save
    redirect_to reservations_path, notice: "予約完了しました"
  else
    render :new
  end
end



  def index
  @reservations = current_user.reservations.includes(:room).order(created_at: :desc)
end


  private

def reservation_params
  params.require(:reservation).permit(:room_id, :check_in, :check_out, :people)
end
def show
  @reservation = Reservation.find(params[:id])
end


end
