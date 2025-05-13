class ActivitiesController < ApplicationController
    def complete
      activity = Activity.find(params[:id])
      user = User.find(params[:user_id] || 1)
  
      completion = Completion.find_or_create_by(user: user, activity: activity)
      completion.update(completed: true)
  
      render json: { status: 'completed', activity_id: activity.id }
    end
  end  