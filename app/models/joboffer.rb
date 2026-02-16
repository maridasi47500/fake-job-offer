class Joboffer < ApplicationRecord
belongs_to :job
has_many :jobofferhasskills
has_many :skills, through: :jobofferhasskills
has_many :jobofferparts, through: :jobofferhasskills
accepts_nested_attributes_for :jobofferhasskills, allow_destroy: true
after_update :hey
after_create :hey
def hey
if fakeoffer
Jobofferhasskill.all.where(jobskill_id: job.myskill_ids).group(:jobskill_id).order(:id => :desc).map(&:jobskill).to_a.shuffle.each do |s|
p s.myskills.to_a.length, s.id
p s.myskills.map(&:name)
t=s.myskills.try(:sample)
if t
Jobofferhasskill.find_or_create_by(joboffer_id: self.id, skill_id: t.id, jobskill_id: s.id)
#else
#Jobofferhasskill.find_or_create_by(joboffer_id: self.id, skill_id: s.id, jobskill_id: s.id)
end
end
else
x=self.description.split("\n")
x.delete_if {|h|h == "\n"}
x.each do |f|
skill=Skill.find_or_create_by(name: f)
Jobofferhasskill.find_or_create_by(joboffer_id: self.id, skill_id: skill.id)
Jobhasskill.find_or_create_by(job_id: self.job_id, skill_id: skill.id)
end
end
end




end
