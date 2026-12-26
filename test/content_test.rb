# frozen_string_literal: true

require_relative "helper"

# The site's real content: menu links, MSc data, and the site editor's settings.
class ContentTest < Minitest::Test
  STATUSES = ["Done", "In progress", "To do"].freeze

  def yaml(path)
    YAML.safe_load(File.read(File.join(ROOT, path), encoding: "UTF-8"), permitted_classes: [Date, Time], aliases: true)
  end

  def front_matter(path)
    text = File.read(path, encoding: "UTF-8")
    YAML.safe_load(text[/\A---\r?\n(.*?)\r?\n---/m, 1].to_s, permitted_classes: [Date, Time]) || {}
  end

  def pages
    @pages ||= Dir[File.join(ROOT, "_pages", "*.md")].to_h { |f| [f, front_matter(f)] }
  end

  def addresses
    pages.values.map { |p| p["permalink"] }.compact + Dir[File.join(ROOT, "_projects", "*.md")].map { |f| "/projects/#{File.basename(f, '.md')}/" }
  end

  def menu
    JSON.parse(File.read(File.join(ROOT, "_data", "navigation.json"), encoding: "UTF-8"))["menu"]
  end

  def test_every_menu_link_goes_to_a_page
    links = menu.flat_map { |e| [e, *e["items"].to_a] }.map { |e| e["url"].to_s }.reject { |u| u.empty? || u.include?("://") }
    refute_empty links
    assert_empty links - addresses, "menu links with no page"
  end

  def test_no_two_pages_share_an_address
    used = pages.values.map { |p| p["permalink"] }.compact
    assert_equal used.uniq, used
  end

  def test_about_page_keeps_the_site_list
    assert_includes File.read(File.join(ROOT, "_pages", "about.md")), "{% include site_map.liquid %}"
  end

  def test_blog_link
    assert_includes menu.flat_map { |e| e["items"].to_a }.map { |i| i["url"] }, "https://democracyastray.blogspot.com/"
  end

  def test_portfolio_link
    assert_includes menu.map { |e| e["url"] }, "https://gitnharamati.github.io/portfolio/"
  end

  def test_msc_courses
    courses = yaml("_data/msc.yml")["courses"]
    courses.each do |c|
      refute_empty c["name"].to_s
      assert_includes STATUSES, c["status"], c["name"]
      assert_equal c["status"] == "Done", !c["grade"].to_s.empty?, "#{c['name']}: a grade goes with Done, and only with Done"
      assert_includes addresses, c["project"], c["name"] unless c["project"].to_s.empty?
    end
  end

  def test_editor_offers_the_same_statuses
    msc = editor_files.find { |f| f["name"] == "msc" }
    status = msc["fields"].find { |f| f["name"] == "courses" }["fields"].find { |f| f["name"] == "status" }
    assert_equal STATUSES, status["options"]
  end

  def test_editor_knows_every_msc_field
    msc = editor_files.find { |f| f["name"] == "msc" }
    known = msc["fields"].map { |f| f["name"] }
    course_fields = msc["fields"].find { |f| f["name"] == "courses" }["fields"].map { |f| f["name"] }
    data = yaml("_data/msc.yml")
    assert_empty data.keys - known
    assert_empty data["courses"].flat_map(&:keys).uniq - course_fields
  end

  def test_files_the_editor_opens_exist
    editor_files.each { |f| assert File.exist?(File.join(ROOT, f["file"])), f["file"] }
  end

  def test_editor_uploads_go_where_the_phd_page_looks
    folders = editor_files.map { |f| f["media_folder"] }.compact.map { |f| "#{f}/" }
    assert_equal [PhdResearch::PDF_DIR, PhdResearch::BIB_DIR].sort, folders.sort
  end

  def test_bibliographies_can_be_read
    Dir[File.join(ROOT, "assets/bibliography/phd/*.bib")].each do |file|
      expected = File.read(file, encoding: "UTF-8").scan(/^\s*@(?!string|comment|preamble)\w+\s*[{(]/i).size
      assert_equal expected, BibTeX.open(file, filter: :latex).data.grep(BibTeX::Entry).size, File.basename(file)
    end
  end

  def test_tests_are_not_published
    assert_includes yaml("_config.yml")["exclude"], "test/"
  end

  private

  def editor_files
    @editor_files ||= yaml("admin/config.yml")["collections"].flat_map { |c| c["files"].to_a }
  end
end
