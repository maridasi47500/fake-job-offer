class Jobofferhasskill < ApplicationRecord
belongs_to :skill
belongs_to :joboffer
belongs_to :jobskill, class: "Skill", optional: true
end
