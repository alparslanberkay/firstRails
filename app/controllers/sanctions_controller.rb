class SanctionsController < ApplicationController
  before_action :set_sanction, only: [:show, :edit, :update, :destroy]

  def index
    query       = params[:q]
    country     = params[:country]
    birthdate   = params[:birthdate]
    entity_type = params[:entity_type]
    reg_number  = params[:registration_number]
    incorp_date = params[:incorporation_date]

    # Veritabanı sorgusu
    @sanctions = if query.present?
      Sanction.where("name LIKE ? OR country LIKE ?", "%#{query}%", "%#{query}%")
    else
      Sanction.all
    end

    # API sorgusu
    @api_results = []
    if query.present?
      @api_results = search_api(query, country, birthdate, entity_type, reg_number, incorp_date)
    end
  end

  def new
    @sanction = Sanction.new
  end

  def create
    @sanction = Sanction.new(sanction_params)
    if @sanction.save
      redirect_to sanctions_path, notice: "Sanction başarıyla kaydedildi."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @sanction.update(sanction_params)
      redirect_to sanctions_path, notice: "Sanction güncellendi."
    else
      render :edit
    end
  end

  def destroy
    @sanction.destroy
    redirect_to sanctions_path, notice: "Sanction silindi."
  end

  private

  def set_sanction
    @sanction = Sanction.find(params[:id])
  end

  def sanction_params
    params.require(:sanction).permit(:name, :entity_type, :country, :birthdate, :registration_number, :incorporation_date)
  end

  def search_api(query, country, birthdate, entity_type, reg_number, incorp_date)
    body = {
      queries: {
        match: {
          schema: entity_type.presence || "Person",
          properties: {
            name: [query]
          }
        }
      }
    }

    # Person ise doğum tarihi ve ülke ekle
    if entity_type == "Person"
      body[:queries][:match][:properties][:birthDate] = [birthdate] if birthdate.present?
      body[:queries][:match][:properties][:country]   = [country] if country.present?
    end

    # Firma ise registration_number ve incorporation_date ekle
    if entity_type == "LegalEntity"
      body[:queries][:match][:properties][:registrationNumber] = [reg_number] if reg_number.present?
      body[:queries][:match][:properties][:incorporationDate] = [incorp_date] if incorp_date.present?
      body[:queries][:match][:properties][:country] = [country] if country.present?
    end

    response = HTTParty.post(
      "https://api.opensanctions.org/match/default?algorithm=logic-v1",
      headers: {
        "Content-Type" => "application/json",
        "Authorization" => "ApiKey #{ENV['OPENSANCTIONS_API_KEY']}"
      },
      body: body.to_json
    )

    if response.code == 200
      matches = response.parsed_response["responses"].values.first["results"]
      matches.map do |m|
        {
          # 🔹 Burayı değiştirdim → sadece ilk elemanı alıyor
          name: m["properties"]["name"]&.first,
          country: m["properties"]["country"]&.first,
          birthdate: m["properties"]["birthDate"]&.first,
          registration_number: m["properties"]["registrationNumber"]&.first,
          incorporation_date: m["properties"]["incorporationDate"]&.first,
          dataset: m["datasets"]&.first,  # sadece ilk dataset
          score: m["score"]
        }
      end
    else
      []
    end
  end
end
