module Api
    module V1
        class CategoriesController < ApplicationController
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

            end

            #/api/v1/categories/:id
            def update

            end
            #/api/v1/categories/:id
            def destroy

            end

        end
    end
end