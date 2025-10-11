class HomeController < ApplicationController
  def index
    render json: { wait: "wait" }
  end
end
