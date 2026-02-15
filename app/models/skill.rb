class Skill < ApplicationRecord
has_many :jobofferhasskills, foreign_key: "jobskill_id"
has_many :skills, through: :jobofferhasskills
end
