class Expense < ApplicationRecord
  belongs_to :category

  validates :description, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :date, presence: true
  validate :date_not_in_future

  private

  def date_not_in_future
    return unless date.present?

    errors.add(:date, "cannot be in the future") if date > Date.today
  end
end
