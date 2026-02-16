class Jobofferhasskill < ApplicationRecord

belongs_to :joboffer
belongs_to :jobskill, class_name: "Skill", optional: true
belongs_to :skill
end
