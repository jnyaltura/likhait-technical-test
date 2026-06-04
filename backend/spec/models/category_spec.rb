require 'rails_helper'

RSpec.describe Category, type: :model do
  subject { described_class.new(name: "Food") }

  it "is valid with a name" do
    expect(subject).to be_valid
  end

  it "is invalid without a name" do
    subject.name = nil
    expect(subject).not_to be_valid
    expect(subject.errors[:name]).to include("can't be blank")
  end

  it "is invalid with a blank name" do
    subject.name = "   "
    expect(subject).not_to be_valid
  end

  it "is invalid with a duplicate name (case-insensitive)" do
    Category.create!(name: "Food")
    duplicate = Category.new(name: "food")
    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:name]).to include("has already been taken")
  end

  it "destroys associated expenses when deleted" do
    category = Category.create!(name: "Transport")
    category_id = category.id
    Expense.create!(description: "Taxi", amount: 10.0, category: category, date: Date.today)
    expect { category.destroy }.to change(Expense, :count).by(-1)
  end
end
