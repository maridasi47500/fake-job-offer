class Skill < ApplicationRecord
has_many :jobofferhasskills, foreign_key: "jobskill_id"
#has_many :jobofferhasskills, foreign_key: "skill_id"
has_many :jobhasskills
has_many :jobofferparts, through: :jobhasskills
has_many :skills, through: :jobofferhasskills
def myskills
jobofferhasskills.where.not(jobskill_id: nil).map(&:skill).uniq
end
end
