class ParticipationSpace < ApplicationRecord
  belongs_to :organization
  has_many :activities

  def allowed_for?(user)
    return false unless user.age
    (min_age..max_age).include?(user.age)
  end
end
