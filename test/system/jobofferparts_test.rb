require "application_system_test_case"

class JobofferpartsTest < ApplicationSystemTestCase
  setup do
    @jobofferpart = jobofferparts(:one)
  end

  test "visiting the index" do
    visit jobofferparts_url
    assert_selector "h1", text: "Jobofferparts"
  end

  test "should create jobofferpart" do
    visit jobofferparts_url
    click_on "New jobofferpart"

    fill_in "Name", with: @jobofferpart.name
    click_on "Create Jobofferpart"

    assert_text "Jobofferpart was successfully created"
    click_on "Back"
  end

  test "should update Jobofferpart" do
    visit jobofferpart_url(@jobofferpart)
    click_on "Edit this jobofferpart", match: :first

    fill_in "Name", with: @jobofferpart.name
    click_on "Update Jobofferpart"

    assert_text "Jobofferpart was successfully updated"
    click_on "Back"
  end

  test "should destroy Jobofferpart" do
    visit jobofferpart_url(@jobofferpart)
    click_on "Destroy this jobofferpart", match: :first

    assert_text "Jobofferpart was successfully destroyed"
  end
end
