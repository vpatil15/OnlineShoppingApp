require "test_helper"

class ItemsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @admin = admins(:one)
    sign_in @admin
  end

  test "should get index" do
    sign_out @admin # index is public
    get items_url
    assert_response :success
  end

  test "should get show" do
    sign_out @admin # show is public
    get item_url(items(:one))
    assert_response :success
  end

  test "should get new" do
    get new_item_url
    assert_response :success
  end

  # For create, use POST
  test "should create item" do
    post items_url, params: { item: { name: "Test Item", description: "desc", price: 1.0, image_url: "" } }
    assert_response :redirect
  end

  test "should get edit" do
    get edit_item_url(items(:one))
    assert_response :success
  end

  # For update, use PATCH
  test "should update item" do
    patch item_url(items(:one)), params: { item: { name: "Updated" } }
    assert_response :redirect
  end

  # For destroy, use DELETE
  test "should destroy item" do
    delete item_url(items(:one))
    assert_response :redirect
  end
end
