class JobofferpartsController < ApplicationController
  before_action :set_jobofferpart, only: %i[ show edit update destroy ]

  # GET /jobofferparts or /jobofferparts.json
  def index
    @jobofferparts = Jobofferpart.all
  end

  # GET /jobofferparts/1 or /jobofferparts/1.json
  def show
  end

  # GET /jobofferparts/new
  def new
    @jobofferpart = Jobofferpart.new
  end

  # GET /jobofferparts/1/edit
  def edit
  end

  # POST /jobofferparts or /jobofferparts.json
  def create
    @jobofferpart = Jobofferpart.new(jobofferpart_params)

    respond_to do |format|
      if @jobofferpart.save
        format.html { redirect_to @jobofferpart, notice: "Jobofferpart was successfully created." }
        format.json { render :show, status: :created, location: @jobofferpart }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @jobofferpart.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /jobofferparts/1 or /jobofferparts/1.json
  def update
    respond_to do |format|
      if @jobofferpart.update(jobofferpart_params)
        format.html { redirect_to @jobofferpart, notice: "Jobofferpart was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @jobofferpart }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @jobofferpart.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /jobofferparts/1 or /jobofferparts/1.json
  def destroy
    @jobofferpart.destroy!

    respond_to do |format|
      format.html { redirect_to jobofferparts_path, notice: "Jobofferpart was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_jobofferpart
      @jobofferpart = Jobofferpart.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def jobofferpart_params
      params.require(:jobofferpart).permit(:name)
    end
end
