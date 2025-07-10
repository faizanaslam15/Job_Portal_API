require 'swagger_helper'

RSpec.describe 'Jobs API', swagger_doc: 'v1/swagger.json', type: :request do
  path '/jobs' do
    get('List all jobs') do
      tags 'Jobs'
      produces 'application/json'
      response(200, 'successful') do
        run_test!
      end
    end
  end
end
