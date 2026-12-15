class DishesController < ApplicationController
  def index
    @dishes = Dish.all
  end

  def new
    @dish = Dish.new
  end

  def create
    @dish = Dish.new(dish_params)
    if @dish.save
      redirect_to dishes_path, notice: "Plat créé"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @dish = Dish.find(params[:id])
    @dish.destroy
    redirect_to dishes_path, status: :see_other
    if @dish.destroy
      redirect_to dishes_path, notice: "Plat supprimé", status: :see_other
    else
      redirect_to dishes_path, alert: "Ce plat est servi dans un restaurant, impossible de le supprimer.", status: :see_other
    end
  end

  private

  def dish_params
    params.require(:dish).permit(:name, :category, :description)
  end

end
