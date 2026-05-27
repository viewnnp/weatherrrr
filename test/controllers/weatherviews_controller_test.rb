require "test_helper"

class WeatherviewsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @weatherview = weatherviews(:one)
  end

  test "should get index" do
    get weatherviews_url
    assert_response :success
  end

  test "should get new" do
    get new_weatherview_url
    assert_response :success
  end

  test "should create weatherview" do
    assert_difference("Weatherview.count") do
      post weatherviews_url, params: { weatherview: {} }
    end

    assert_redirected_to weatherview_url(Weatherview.last)
  end

  test "should show weatherview" do
    get weatherview_url(@weatherview)
    assert_response :success
  end

  test "should get edit" do
    get edit_weatherview_url(@weatherview)
    assert_response :success
  end

  test "should update weatherview" do
    patch weatherview_url(@weatherview), params: { weatherview: {} }
    assert_redirected_to weatherview_url(@weatherview)
  end

  test "should destroy weatherview" do
    assert_difference("Weatherview.count", -1) do
      delete weatherview_url(@weatherview)
    end

    assert_redirected_to weatherviews_url
  end
end
