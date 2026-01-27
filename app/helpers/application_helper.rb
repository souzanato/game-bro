module ApplicationHelper
  def page_header(title: "", subtitle: "")
    title = controller_name if title.blank?

    content_for(:title) { title }

    content_tag :div, class: "page-header" do
      concat content_tag(:h1, title, class: "page-title")
      concat content_tag(:p, subtitle, class: "page-description")
    end
  end
end
