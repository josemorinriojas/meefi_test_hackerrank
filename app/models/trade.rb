class Trade < ApplicationRecord
  enum :trade_type, { buy: 0, sell: 1 }

  validates :trade_type, presence: true, inclusion: { in: trade_types.keys }
  validates :shares, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }
end 