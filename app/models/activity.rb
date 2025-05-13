class Activity < ApplicationRecord
  belongs_to :program
  has_many :completions
  has_many :users, through: :completions
end
