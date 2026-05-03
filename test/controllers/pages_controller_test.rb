require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "home renders Pixeluis positioning and lead magnet copy" do
    get root_path

    assert_response :success
    assert_select "title", text: /Pixeluis/
    assert_select "h1", text: /Design and engineering under one roof/
    assert_select "#pricing", text: /Audit/
    assert_select "#pricing", text: /Redesign/
    assert_select "#pricing", text: /Full Build/
    assert_select "#free-brief", text: /Free Website Brief Template/
    assert_select "#free-brief form input[type=email][name=email_address]"
    assert_select "#free-brief form button", text: /Get the free brief/
    assert_select "#faq", text: /What if I’m not ready to hire Pixeluis yet\?/
  end
end
