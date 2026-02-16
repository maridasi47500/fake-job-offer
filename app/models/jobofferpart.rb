class Jobofferpart < ApplicationRecord

has_many :jobhasskills
attr_accessor :job_id
has_many :skills, through: :jobhasskills
def myskills
x=jobhasskills.where(job_id: self.job_id).map(&:skill)
if x.length == 0
[Skill.new(name: "aucune skill selectionnee")]
else
x
end
end
end
