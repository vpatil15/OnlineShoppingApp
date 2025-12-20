require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get new_order_url
    assert_response :success
  end

  # For create, use POST
  test "should create order" do
    post orders_url, params: { order: { name: "Test", email: "order@example.com", address: "123 St" } }
    assert_response :redirect
  end

  test "should get show" do
    get order_url(orders(:one))
    assert_response :success
  end
end
