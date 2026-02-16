require "test_helper"

class LettresControllerTest < ActionDispatch::IntegrationTest
  setup do
    @lettre = lettres(:one)
  end

  test "should get index" do
    get lettres_url
    assert_response :success
  end

  test "should get new" do
    get new_lettre_url
    assert_response :success
  end

  test "should create lettre" do
    assert_difference("Lettre.count") do
      post lettres_url, params: { lettre: { content: @lettre.content } }
    end

    assert_redirected_to lettre_url(Lettre.last)
  end

  test "should show lettre" do
    get lettre_url(@lettre)
    assert_response :success
  end

  test "should get edit" do
    get edit_lettre_url(@lettre)
    assert_response :success
  end

  test "should update lettre" do
    patch lettre_url(@lettre), params: { lettre: { content: @lettre.content } }
    assert_redirected_to lettre_url(@lettre)
  end

  test "should destroy lettre" do
    assert_difference("Lettre.count", -1) do
      delete lettre_url(@lettre)
    end

    assert_redirected_to lettres_url
  end
end
