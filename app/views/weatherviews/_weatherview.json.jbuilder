json.extract! weatherview, :id, :created_at, :updated_at
json.url weatherview_url(weatherview, format: :json)
