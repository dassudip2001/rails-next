module Api
    module V1
        class CategoriesController < ApplicationController

            before_action :set_category, only: [:show, :update, :destroy]
            # /api/v1/categories
            def index
                @categories = Category.all
                render json: @categories
            end

            # /api/v1/categories
            def create

            end

            #/api/v1/categories/:id
            def show
                if @category
                    render json: @category
                else
                    render json: { error: "Category not found" }, status: :not_found
                end
            end

            #/api/v1/categories/:id
            def update

            end
            #/api/v1/categories/:id
            def destroy

            end


            private

            def set_category
                @category = Category.find(params[:id])
            end

        end
    end
end