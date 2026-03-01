module Api
  module V1
    class ChallengesController < ApplicationController
      before_action :authenticate_user!, except: [:index, :show]
      before_action :set_challenge, only: %i[ show update destroy ]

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
        if @challenge
          render json: @challenge
        else
          render json: { error: "Challenge not found" }, status: :not_found
        end
      end

      # /api/v1/challenges/:id
      def update
        if @challenge.update(challenge_params)
          render json: @challenge
        else
          render json: @challenge.errors, status: :unprocessable_entity
        end

      end

      # /api/v1/challenges/:id
      def destroy
        
        if @challenge.destroy
          head :no_content
        else
          render json: { error: "Failed to delete challenge" }, status: :unprocessable_entity
        end

      end


      private 

      def set_challenge
        @challenge = Challenge.find(params[:id])
      end
      def challenge_params
        params.require(:challenge).permit(:title, :description, :strt_data, :end_date)
      end

    end
  end
end
