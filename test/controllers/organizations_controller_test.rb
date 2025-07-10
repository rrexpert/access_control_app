require "test_helper"

class OrganizationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @organization = organizations(:one)
    @membership = memberships(:one)
    sign_in @user
  end

  test "should get index" do
    get organizations_url
    assert_response :success
  end

  test "should show organization if member" do
    @organization.users << @user unless @organization.users.include?(@user)
    get organization_url(@organization)
    assert_response :success
  end

  test "should not show organization if not member" do
    @organization.users.delete(@user)
    get organization_url(@organization)
    assert_redirected_to root_path
    assert_equal 'You are not authorized to perform this action.', flash[:alert]
  end

  test "should get new" do
    get new_organization_url
    assert_response :success
  end

  test "should create organization and assign admin role" do
    assert_difference('Organization.count') do
      post organizations_url, params: { organization: { name: 'Test Org' } }
    end
    org = Organization.last
    assert org.memberships.find_by(user: @user, role: 'admin')
    assert_redirected_to organization_url(org)
  end
end
