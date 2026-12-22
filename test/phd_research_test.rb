# frozen_string_literal: true

require_relative "helper"

# _plugins/phd_research.rb and _includes/phd_research.liquid: what the PhD page lists, and which PDFs stay off the site.
class PhdResearchTest < Minitest::Test
  include SiteHelper

  PDFS = "assets/pdf/phd/"
  BIBS = "assets/bibliography/phd/"
  RESERVED = "© The Author(s), under exclusive license to Springer Nature Switzerland AG 2024\nhttps://doi.org/10.1007/978-3-031-54249-7"

  def setup
    super
    use "_includes/phd_research.liquid"
    write "phd.html", "---\npermalink: /phd/\n---\n{% include phd_research.liquid %}"
  end

  def research
    build.data["phd_research"]
  end

  def need_pdf_tools
    skip "needs pdftotext and pdfinfo (poppler-utils)" unless PhdResearch::Generator.new.send(:tools_available?)
  end

  # --- files are listed by themselves ----------------------------------------------------------

  def test_empty_folders
    build
    assert_includes page("phd/index.html"), "No PDFs yet."
    assert_includes page("phd/index.html"), "No bibliography entries yet."
  end

  def test_pdfs_are_listed_alphabetically_and_open_in_a_new_tab
    write "#{PDFS}zebra_study.pdf", pdf("Hello")
    write "#{PDFS}Apple-paper.PDF", pdf("Hello")
    write "#{PDFS}notes.txt", "not a PDF"
    write "assets/pdf/other.pdf", pdf("Hello")
    assert_equal ["Apple paper", "zebra study"], (research["pdfs"].map { |p| p["title"] })
    html = page("phd/index.html")
    assert_includes html, "PDFs (2)"
    assert_match(%r{<a href="/assets/pdf/phd/zebra_study.pdf" target="_blank" rel="noopener">zebra study</a>}, html)
  end

  def test_names_with_spaces_accents_and_symbols_link_correctly
    write "#{PDFS}Études & more #1.pdf", pdf("Hello")
    entry = research["pdfs"].first
    assert_equal "/assets/pdf/phd/%C3%89tudes%20%26%20more%20%231.pdf", entry["url"]
    assert_includes page("phd/index.html"), "Études &amp; more #1</a>"
  end

  def test_isbn_and_article_number_are_left_out_of_the_title
    gen = PhdResearch::Generator.new
    {
      "An Introduction to Ethics in Robotics and AI 978-3-030-51110-4.pdf" => "An Introduction to Ethics in Robotics and AI",
      "Ethical approaches s00146-024-02040-9.pdf" => "Ethical approaches",
      "Floridi 2018 AI4People.pdf" => "Floridi 2018 AI4People",
    }.each { |file, title| assert_equal title, gen.send(:title_from_filename, file) }
  end

  def test_sizes
    gen = PhdResearch::Generator.new
    assert_equal ["900 B", "2 KB", "1.5 MB"], ([900, 2048, 1_572_864].map { |n| gen.send(:human_size, n) })
  end

  # --- rights check ----------------------------------------------------------------------------

  def test_reserved_pdf_is_kept_off_the_site_and_listed_by_doi
    need_pdf_tools
    write "#{PDFS}book.pdf", pdf(RESERVED, title: "A Reserved Book", author: "Siar Sarferaz")
    write "#{PDFS}open.pdf", pdf("Hello")
    data = research
    refute published?("#{PDFS}book.pdf"), "a rights-reserved PDF was published"
    assert published?("#{PDFS}open.pdf")
    assert_equal ["book.pdf"], data["withheld"]
    assert_equal ["open"], (data["pdfs"].map { |p| p["title"] })
    entry = data["bib_entries"].first
    assert_equal ["A Reserved Book", "Siar Sarferaz", "2024", "Springer", "https://doi.org/10.1007/978-3-031-54249-7"],
                 entry.values_at("title", "authors", "year", "venue", "link")
    refute_includes page("phd/index.html"), "book.pdf"
  end

  def test_open_access_wins_over_a_reserved_notice
    need_pdf_tools
    write "#{PDFS}a.pdf", pdf("All rights reserved.\nThis is licensed under a Creative Commons Attribution licence.")
    assert_empty research["withheld"]
    assert published?("#{PDFS}a.pdf")
  end

  def test_notice_on_the_last_page_is_found
    need_pdf_tools
    write "#{PDFS}long.pdf", pdf((["Text"] * 19) + ["All rights reserved."])
    assert_equal ["long.pdf"], research["withheld"]
  end

  def test_wordings_of_the_notice
    reserved = ["All rights are solely and exclusively licensed by the Publisher", "under an exclusive licence to Springer",
                "ALL RIGHTS\nRESERVED"]
    reserved.each { |text| assert_match PhdResearch::RESTRICTED, text }
    refute_match PhdResearch::RESTRICTED, "The rights of workers are reserved for chapter 3"
    ["Open Access This article is licensed", "licensed under CC BY 4.0", "CC-BY-NC-ND 4.0"].each { |text| assert_match PhdResearch::OPEN, text }
    refute_match PhdResearch::OPEN, "Open access to courts"
  end

  def test_without_the_pdf_tools_the_build_still_works
    write "#{PDFS}a.pdf", pdf(RESERVED)
    path = ENV.fetch("PATH", nil)
    ENV["PATH"] = @dir
    assert_equal 1, research["pdfs"].size
  ensure
    ENV["PATH"] = path if path
  end

  def test_a_damaged_pdf_doesnt_break_the_build
    write "#{PDFS}broken.pdf", "this is not a PDF"
    assert_equal ["broken"], (research["pdfs"].map { |p| p["title"] })
  end

  # --- bibliography ----------------------------------------------------------------------------

  def test_entry_with_authors_venue_and_note
    write "#{BIBS}a.bib", <<~BIB
      @article{floridi, title={{AI4People}: An Ethical Framework}, author={Floridi, Luciano and Cowls, Josh},
        journal={Minds and Machines}, year={2018}, doi={https://doi.org/10.1007/s11023-018-9482-5}, note={Read this <first>}}
    BIB
    entry = research["bib_entries"].first
    assert_equal ["AI4People: An Ethical Framework", "Floridi, L., Cowls, J.", "2018", "Minds and Machines"],
                 entry.values_at("title", "authors", "year", "venue")
    assert_equal "https://doi.org/10.1007/s11023-018-9482-5", entry["link"]
    assert_includes page("phd/index.html"), "Read this &lt;first&gt;"
  end

  def test_url_wins_over_doi
    write "#{BIBS}a.bib", "@misc{x, title={T}, url={https://x.test/a}, doi={10.1/x}}"
    assert_equal "https://x.test/a", research["bib_entries"].first["link"]
  end

  def test_long_author_lists_and_editors
    write "#{BIBS}a.bib", <<~BIB
      @book{many, title={Many}, author={A, Ann and B, Bob and C, Cy and D, Di}}
      @book{edited, title={Edited}, editor={Z, Zed}}
    BIB
    assert_equal ["A, A., B, B., C, C. et al.", "Z, Z. (Eds.)"], (research["bib_entries"].map { |e| e["authors"] })
  end

  def test_sorted_by_first_author_across_files
    write "#{BIBS}1.bib", "@misc{z, title={T1}, author={Zed, A}}"
    write "#{BIBS}2.bib", "@misc{a, title={T2}, author={abel, B}}"
    assert_equal %w[T2 T1], (research["bib_entries"].map { |e| e["title"] })
  end

  def test_same_doi_twice_is_listed_once
    write "#{BIBS}1.bib", "@misc{one, title={First}, doi={10.1/ABC}}"
    write "#{BIBS}2.bib", "@misc{two, title={Second}, doi={10.1/abc}}"
    assert_equal ["First"], (research["bib_entries"].map { |e| e["title"] })
  end

  def test_hand_written_entry_replaces_the_one_made_from_a_pdf
    need_pdf_tools
    write "#{PDFS}book.pdf", pdf(RESERVED, title: "From the PDF")
    write "#{BIBS}a.bib", "@book{x, title={By hand}, doi={10.1007/978-3-031-54249-7}}"
    assert_equal ["By hand"], (research["bib_entries"].map { |e| e["title"] })
  end

  def test_one_bad_entry_is_marked_and_the_rest_are_listed
    write "#{BIBS}a.bib", "@misc{good, title={Good}}\n\n@misc{bad, title={Never closed\n"
    data = research
    assert data["bib_files"].first["error"]
    assert_includes page("phd/index.html"), "some entries couldn't be read"
  end
end
