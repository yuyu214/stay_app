class FacilitiesController < ApplicationController
  


  def index
   @facilities = Facility.all.order(created_at: :desc)

  end

  def show
    @facility = Facility.find(params[:id])
  end

  def new
    @facility = Facility.new
  end

  def create
  @facility = current_user.facilities.build(facility_params)

  if @facility.save
    redirect_to facility_path(@facility), notice: "施設を登録しました"
  else
    render :new
  end
end

  private

  def facility_params
    params.require(:facility).permit(:name, :description, :price, :address, :image)
  end
end
