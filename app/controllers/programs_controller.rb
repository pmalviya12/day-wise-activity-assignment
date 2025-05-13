class ProgramsController < ApplicationController
    def day_activities
      program = Program.find(params[:program_id])
      user = User.find(params[:user_id]) # Required param
  
      activities = program.activities.where(day: params[:day])
  
      enriched = activities.map do |activity|
        {
          id: activity.id,
          name: activity.name,
          description: activity.description,
          completed: activity.completions.exists?(user: user, completed: true)
        }
      end
  
      render json: enriched
    end
  end
  