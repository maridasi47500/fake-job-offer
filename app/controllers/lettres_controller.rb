class LettresController < ApplicationController
  before_action :set_lettre, only: %i[ show edit update destroy ]

  # GET /lettres or /lettres.json
  def index
    @lettres = Lettre.all
  end

  # GET /lettres/1 or /lettres/1.json
  def show
  end

  # GET /lettres/new
  def new
    @lettre = Lettre.new
  end

  # GET /lettres/1/edit
  def edit
  end

  # POST /lettres or /lettres.json
  def create
    @lettre = Lettre.new(lettre_params)

    respond_to do |format|
      if @lettre.save
        format.html { redirect_to @lettre, notice: "Lettre was successfully created." }
        format.json { render :show, status: :created, location: @lettre }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @lettre.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /lettres/1 or /lettres/1.json
  def update
    respond_to do |format|
      if @lettre.update(lettre_params)
        format.html { redirect_to @lettre, notice: "Lettre was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @lettre }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @lettre.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /lettres/1 or /lettres/1.json
  def destroy
    @lettre.destroy!

    respond_to do |format|
      format.html { redirect_to lettres_path, notice: "Lettre was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_lettre
      @lettre = Lettre.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def lettre_params
      params.require(:lettre).permit(:content)
    end
end
