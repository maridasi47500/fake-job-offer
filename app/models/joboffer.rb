class Joboffer < ApplicationRecord
belongs_to :job
has_many :jobofferhasskills
has_many :skills, through: :jobofferhasskills
has_many :jobofferparts, through: :jobofferhasskills
accepts_nested_attributes_for :jobofferhasskills, allow_destroy: true
after_update :hey
after_create :hey
def hey
if joboffer.fakeoffer
joboffer.job.jobofferparts.distinct.each do |j|
<p><%=j.name%></p>
Jobhasskill.where(joboffertpart_id: j.id, skill_id: self.skill_ids).collect{|g| g.skill}.each do |s|
t=s.skills.sample
if t
self.skills << t
else
self.skills << s
end
end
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
