class Job < ApplicationRecord
has_many :jobhasskills
has_many :jobofferparts, through: :jobhasskills
has_many :skills, through: :jobhasskills
accepts_nested_attributes_for :jobhasskills, allow_destroy: true
def myskill_ids
jobhasskills.where.not(jobofferpart_id: nil).map(&:skill_id)
end


end
