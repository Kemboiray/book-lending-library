require "test_helper"

class BorrowingsControllerTest < ActionDispatch::IntegrationTest
  test "should return 404 for admin users" do
    sign_in_as(users(:admin))
    get borrowings_url
    assert_response :not_found
  end

  test "should get index for member users" do
    sign_in_as(users(:member1))
    get borrowings_url
    assert_response :success
  end
end
