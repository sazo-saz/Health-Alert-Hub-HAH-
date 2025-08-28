require "test_helper"

class AqiGameControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get aqi_game_index_url
    assert_response :success
  end
end
