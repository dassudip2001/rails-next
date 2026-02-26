module Api
  module V1
    class ChallengesController < ApplicationController

      # GET    /api/v1/challenges
      def index

        @challenges= Challenge.all
        render json: @challenges
      end
      #  /api/v1/challenges
      def create

        challenge = Challenge.new(challenge_params)
        if challenge.save
          render json: challenge, status: :created
        else
          render json: challenge.errors, status: :unprocessable_entity
        end

      end
      
      # /api/v1/challenges/:id
      def show

      end

      # /api/v1/challenges/:id
      def update

      end

      # /api/v1/challenges/:id
      def destroy

      end


      private 

      def challenge_params
        params.require(:challenge).permit(:title, :description, :strt_data, :end_date)
      end

    end
  end
end
