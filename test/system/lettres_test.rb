require "application_system_test_case"

class LettresTest < ApplicationSystemTestCase
  setup do
    @lettre = lettres(:one)
  end

  test "visiting the index" do
    visit lettres_url
    assert_selector "h1", text: "Lettres"
  end

  test "should create lettre" do
    visit lettres_url
    click_on "New lettre"

    fill_in "Content", with: @lettre.content
    click_on "Create Lettre"

    assert_text "Lettre was successfully created"
    click_on "Back"
  end

  test "should update Lettre" do
    visit lettre_url(@lettre)
    click_on "Edit this lettre", match: :first

    fill_in "Content", with: @lettre.content
    click_on "Update Lettre"

    assert_text "Lettre was successfully updated"
    click_on "Back"
  end

  test "should destroy Lettre" do
    visit lettre_url(@lettre)
    click_on "Destroy this lettre", match: :first

    assert_text "Lettre was successfully destroyed"
  end
end
