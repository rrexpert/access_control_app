class Activity < ApplicationRecord
  belongs_to :participation_space

  delegate :organization, to: :participation_space

  scope :visible_to, ->(user) {
    joins(:participation_space)
      .where('participation_spaces.min_age <= ? AND participation_spaces.max_age >= ?', user.age, user.age)
  }

  # Placeholder for age-appropriate content filtering
  def age_appropriate_for?(user)
    # Implement content filtering logic here
    true
  end
end
