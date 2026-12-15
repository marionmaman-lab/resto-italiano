class LinesController < ApplicationController
  def new
    @restaurant = Restaurant.find(params[:restaurant_id])
    @line = Line.new
  end

  def create
    @restaurant = Restaurant.find(params[:restaurant_id])
    @line = Line.new(line_params)
    @line.restaurant = @restaurant
    if @line.save
      redirect_to restaurant_path(@restaurant), notice: "Plat ajouté à la carte"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @line = Line.find(params[:id])
    @restaurant = @line.restaurant
  end

  def update
    @line = Line.find(params[:id])
    @restaurant = @line.restaurant
    if @line.update(line_params)
      redirect_to restaurant_path(@restaurant), notice: "Ligne modifiée"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @line = Line.find(params[:id])
    @line.destroy
    redirect_to restaurant_path(@line.restaurant), notice: "Plat retiré de la carte", status: :see_other
  end

  private

  def line_params
    params.require(:line).permit(:price, :note, :dish_id)
  end

end
