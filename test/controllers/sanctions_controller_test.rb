require "test_helper"

class SanctionsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get sanctions_index_url
    assert_response :success
  end

  test "should get new" do
    get sanctions_new_url
    assert_response :success
  end

  test "should get create" do
    get sanctions_create_url
    assert_response :success
  end
end
