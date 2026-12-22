# frozen_string_literal: true

require_relative "helper"

# The menu, the About page's site list, and the MSc table, with sample data.
class TemplatesTest < Minitest::Test
  include SiteHelper

  MENU = [
    { "title" => "About", "url" => "/", "items" => [] },
    { "title" => "Blogs", "url" => "", "items" => [
      { "title" => "Politics", "url" => "/blog/politics/" }, { "title" => "divider", "url" => "" },
      { "title" => "Astray", "url" => "https://blog.example/" }
    ] },
    { "title" => "Papers", "url" => "", "items" => [{ "title" => "All papers", "url" => "/papers/" }] },
    { "title" => "Secret", "url" => "/secret/", "hidden" => true, "items" => [] },
  ].freeze

  def setup
    super
    use "_includes/site_map.liquid", "_includes/header.liquid", "_pages/msc.md"
    write "_data/navigation.json", JSON.generate("menu" => MENU)
    write "papers.html", "---\npermalink: /papers/\ndescription: My papers.\n---\n{% include header.liquid %}"
    write "map.html", "---\npermalink: /map/\n---\n{% include site_map.liquid %}"
    write "_data/msc.yml", YAML.dump("program" => "MSc", "university" => "LU", "courses" => [])
  end

  def test_site_list_follows_the_menu
    build
    html = page("map/index.html")
    assert_includes html, '<a href="/papers/">Papers</a>'
    assert_includes html, ": My papers."
    assert_match(%r{<strong>Blogs</strong>\s*<ul>}, html)
    assert_includes html, '<a href="https://blog.example/" target="_blank" rel="noopener">Astray</a>'
    %w[Secret divider About].each { |word| refute_includes html, word }
  end

  def test_menu
    build
    html = page("papers/index.html")
    assert_equal 1, html.scan("dropdown-divider").size
    assert_equal 1, html.scan(/class="nav-link dropdown-toggle"/).size     # a single sub-item is a plain link
    assert_match(%r{class="nav-item active">\s*<a class="nav-link" href="/papers/"}, html)
    assert_match(%r{href="https://blog.example/"\s+target="_blank" rel="noopener"}, html)
    refute_includes html, "Secret"
  end

  def test_links_include_the_base_address
    build("baseurl" => "/site")
    assert_includes page("map/index.html"), 'href="/site/papers/"'
    assert_includes page("map/index.html"), 'href="/site/blog/politics/"'
    assert_includes page("papers/index.html"), 'href="/site/blog/politics/"'
  end

  def test_msc_table
    write "_data/msc.yml", YAML.dump(
      "program" => "MSc", "university" => "LU", "gpa" => "7.33", "courses" => [
        { "name" => "Ethics", "term" => "Spring 2026", "status" => "Done", "grade" => "A-" },
        { "name" => "Games", "term" => "Fall 2026", "status" => "In progress", "built" => "Future Land", "project" => "/projects/3/" },
      ]
    )
    build
    html = page("msc/index.html")
    assert_includes html, "Cumulative GPA: 7.33"
    assert_includes html, "<td>Ethics</td><td>Spring 2026</td><td>Done</td><td>A-</td><td></td>"
    assert_includes html, '<a href="/projects/3/">Future Land</a>'
  end

  def test_msc_without_a_gpa
    build
    refute_includes page("msc/index.html"), "GPA"
  end
end
