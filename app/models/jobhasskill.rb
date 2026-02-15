class Jobhasskill < ApplicationRecord
belongs_to :job
belongs_to :skill
belongs_to :jobofferpart, optional: true
end
