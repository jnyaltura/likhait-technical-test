require 'rails_helper'

RSpec.describe Expense, type: :model do
  let(:category) { Category.create!(name: "Food") }

  subject do
    described_class.new(description: "Lunch", amount: 10.0, category: category, date: Date.today)
  end

  it "is valid with valid attributes" do
    expect(subject).to be_valid
  end

  it "is invalid without a description" do
    subject.description = nil
    expect(subject).not_to be_valid
    expect(subject.errors[:description]).to include("can't be blank")
  end

  it "is invalid with a blank description" do
    subject.description = "   "
    expect(subject).not_to be_valid
  end

  it "is invalid with a negative amount" do
    subject.amount = -5
    expect(subject).not_to be_valid
    expect(subject.errors[:amount]).to be_present
  end

  it "is invalid with a zero amount" do
    subject.amount = 0
    expect(subject).not_to be_valid
  end

  it "is invalid without a date" do
    subject.date = nil
    expect(subject).not_to be_valid
    expect(subject.errors[:date]).to be_present
  end

  it "is invalid without a category" do
    subject.category = nil
    expect(subject).not_to be_valid
  end

  it "is invalid with a future date" do
    subject.date = Date.today + 1
    expect(subject).not_to be_valid
    expect(subject.errors[:date]).to include("cannot be in the future")
  end

  it "is valid with today's date" do
    subject.date = Date.today
    expect(subject).to be_valid
  end

  it "is valid with a past date" do
    subject.date = Date.today - 30
    expect(subject).to be_valid
  end
end
