class Article < ApplicationRecord
  validates :title, presence: true, length: { minimum: 8, maximum: 100}
  validates :description, presence: true, length: { minimum: 10, maximum: 1000}
  validate :reasonable_date
  validates :date, presence: true

    private
    def reasonable_date
      if date.present?
      parsed_date = date.is_a?(String) ? Date.parse(date) : date

      if parsed_date.present? && parsed_date > Date.today
        errors.add(:date, "You aint time traveler brochacho")
      elsif parsed_date < 100.years.ago
        errors.add(:date, "Does fossils understand how to use a website?")
      end
    end
  end
end
