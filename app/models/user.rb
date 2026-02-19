class User < ApplicationRecord
  has_many :books, foreign_key: 'user_email'
end
