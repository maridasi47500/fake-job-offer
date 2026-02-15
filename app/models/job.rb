class Job < ApplicationRecord
has_many :jobhasskills
has_many :jobofferparts, through: :jobhasskills
accepts_nested_attributes_for :jobhasskills, allow_destroy: true


end
