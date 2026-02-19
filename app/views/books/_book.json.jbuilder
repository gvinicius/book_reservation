json.extract! book, :id, :user_email, :status, :created_at, :updated_at
json.url book_url(book, format: :json)
