class TradesController < ApplicationController
  def index
    trades = filtered_trades.order(:id)
    render json: trades.as_json(only: [:id, :trade_type, :user_id, :symbol, :shares, :price, :timestamp])
  end

  def show
    trade = Trade.find_by(id: params[:id])
    if trade
      render json: trade.as_json(only: [:id, :trade_type, :user_id, :symbol, :shares, :price, :timestamp])
    else
      head :not_found
    end
  end

  def create
    trade = Trade.new(trade_params)
    if trade.save
      render json: trade.as_json(only: [:id, :trade_type, :user_id, :symbol, :shares, :price, :timestamp]), status: :created
    else
      head :bad_request
    end
  rescue ArgumentError => e
    head :bad_request
  end

  def delete_not_allowed
    head :method_not_allowed
  end

  def put_not_allowed
    head :method_not_allowed
  end

  def patch_not_allowed
    head :method_not_allowed
  end

  private

  def trade_params
    params.require(:trade).permit(:trade_type, :user_id, :symbol, :shares, :price, :timestamp)
  end

  def filtered_trades
    trades = Trade.all
    trades = filter_by_user(trades)
    trades = filter_by_trade_type(trades)
    trades
  end

  def filter_by_user(trades)
    return trades unless params[:user_id].present?

    trades.where(user_id: params[:user_id])
  end

  def filter_by_trade_type(trades)
    return trades unless params[:trade_type].present?

    trades.where(trade_type: params[:trade_type])
  end
end 