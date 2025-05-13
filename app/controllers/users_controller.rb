class UsersController < ApplicationController
    def progress
      user = User.find(params[:user_id])
      completed = user.completions.where(completed: true).count
      total = Activity.count
  
      render json: { completed: completed, total: total, percentage: (completed * 100 / total) }
    end
  end
  