class User < ApplicationRecord
  devise :database_authenticatable, :registerable

  has_many :memberships, dependent: :destroy
  has_many :organizations, through: :memberships

  has_many :created_organizations, class_name: 'Organization', foreign_key: :creator_id

  attr_accessor :parental_consent_checkbox

  validates :date_of_birth, presence: true
  validate :age_must_be_valid
  validates :parental_consent_checkbox, acceptance: { message: "must be accepted for users under 13" }, if: -> { age_group == :child }
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  before_save :set_parental_consent

  def set_parental_consent
    if age_group == :child
      self.parental_consent = parental_consent_checkbox == "1" || parental_consent_checkbox == true
    end
  end

  def age_must_be_valid
    if date_of_birth.present?
      if age && age < 5
        errors.add(:date_of_birth, "You must be at least 5 years old to register.")
      end
    else
      errors.add(:date_of_birth, "can't be blank")
    end
  end

  def age
    return unless date_of_birth
    today = Date.today
    age = today.year - date_of_birth.year
    age -= 1 if date_of_birth > today.years_ago(age)
    age
  end

  def age_group
    return :unknown unless age
    return :child if age < 13
    return :teen if age < 18
    :adult
  end

  def age_group_label
    {
      child: "Under 13 (Child)",
      teen: "13–17 (Teen)",
      adult: "18+ (Adult)",
      unknown: "Unknown"
    }[age_group]
  end

  def admin_of?(organization)
    memberships.approved.find_by(organization: organization)&.role&.name == "Admin"
  end

  def member_of?(organization)
    memberships.approved.exists?(organization: organization)
  end
end
