class User < ApplicationRecord
  has_many :completions
  has_many :activities, through: :completions
end
