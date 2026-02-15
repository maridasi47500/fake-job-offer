class Jobofferpart < ApplicationRecord

has_many :jobhasskills
has_many :skills, through: :jobhasskills
end
