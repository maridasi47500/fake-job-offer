require "test_helper"

class JobofferpartsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @jobofferpart = jobofferparts(:one)
  end

  test "should get index" do
    get jobofferparts_url
    assert_response :success
  end

  test "should get new" do
    get new_jobofferpart_url
    assert_response :success
  end

  test "should create jobofferpart" do
    assert_difference("Jobofferpart.count") do
      post jobofferparts_url, params: { jobofferpart: { name: @jobofferpart.name } }
    end

    assert_redirected_to jobofferpart_url(Jobofferpart.last)
  end

  test "should show jobofferpart" do
    get jobofferpart_url(@jobofferpart)
    assert_response :success
  end

  test "should get edit" do
    get edit_jobofferpart_url(@jobofferpart)
    assert_response :success
  end

  test "should update jobofferpart" do
    patch jobofferpart_url(@jobofferpart), params: { jobofferpart: { name: @jobofferpart.name } }
    assert_redirected_to jobofferpart_url(@jobofferpart)
  end

  test "should destroy jobofferpart" do
    assert_difference("Jobofferpart.count", -1) do
      delete jobofferpart_url(@jobofferpart)
    end

    assert_redirected_to jobofferparts_url
  end
end
