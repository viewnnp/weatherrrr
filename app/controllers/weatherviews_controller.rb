class WeatherviewsController < ApplicationController
  before_action :set_weatherview, only: %i[ show edit update destroy ]

  # GET /weatherviews or /weatherviews.json
  def index
    @weatherviews = Weatherview.all
  end

  # GET /weatherviews/1 or /weatherviews/1.json
  def show
  end

  # GET /weatherviews/new
  def new
    @weatherview = Weatherview.new
  end

  # GET /weatherviews/1/edit
  def edit
  end

  # POST /weatherviews or /weatherviews.json
  def create
    @weatherview = Weatherview.new(weatherview_params)

    respond_to do |format|
      if @weatherview.save
        format.html { redirect_to @weatherview, notice: "Weatherview was successfully created." }
        format.json { render :show, status: :created, location: @weatherview }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @weatherview.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /weatherviews/1 or /weatherviews/1.json
  def update
    respond_to do |format|
      if @weatherview.update(weatherview_params)
        format.html { redirect_to @weatherview, notice: "Weatherview was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @weatherview }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @weatherview.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /weatherviews/1 or /weatherviews/1.json
  def destroy
    @weatherview.destroy!

    respond_to do |format|
      format.html { redirect_to weatherviews_path, notice: "Weatherview was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_weatherview
      @weatherview = Weatherview.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def weatherview_params
      params.fetch(:weatherview, {})
    end
end
