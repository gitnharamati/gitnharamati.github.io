# frozen_string_literal: true

require_relative "helper"
require File.join(ROOT, "_plugins", "phd_notes") if File.exist?(File.join(ROOT, "_plugins", "phd_notes.rb"))

# _plugins/phd_notes.rb and _includes/phd_notes.liquid: the numbered notes shown in the frame on the PhD page.
class PhdNotesTest < Minitest::Test
  include SiteHelper

  NOTES = "assets/MD/phd/"

  def setup
    super
    write "_includes/phd_notes.liquid", File.exist?(File.join(ROOT, "_includes/phd_notes.liquid")) ? File.binread(File.join(ROOT, "_includes/phd_notes.liquid")) : ""
    write "phd.html", "---\npermalink: /phd/\n---\n{% include phd_notes.liquid %}"
  end

  def notes
    build.data["phd_notes"]
  end

  def html
    page("phd/index.html")
  end

  def test_notes_are_ordered_by_the_number_in_the_file_name
    write "#{NOTES}10 Ten.md", "ten"
    write "#{NOTES}2 Two.md", "two"
    write "#{NOTES}01 One.md", "one"
    assert_equal [[1, "One"], [2, "Two"], [10, "Ten"]], (notes.map { |n| n.values_at("number", "title") })
    assert_equal %w[1 2 10], html.scan(/<a href="#phd-note-\d+"[^>]*>\s*(\d+)\s*</).flatten
  end

  def test_files_without_a_number_come_last_and_get_the_next_numbers
    write "#{NOTES}About.md", "x"
    write "#{NOTES}03 Three.md", "x"
    assert_equal [[3, "Three"], [4, "About"]], (notes.map { |n| n.values_at("number", "title") })
  end

  def test_the_same_number_twice_still_shows_both
    write "#{NOTES}01 A.md", "x"
    write "#{NOTES}01 B.md", "x"
    assert_equal %w[A B], (notes.map { |n| n["title"] })
    assert_equal 2, notes.map { |n| n["id"] }.uniq.size
  end

  def test_markdown_is_rendered_in_the_frame
    write "#{NOTES}01 One.md", "# Title\n\nSome **bold** text\n\n| a | b |\n|---|---|\n| 1 | 2 |\n"
    build
    assert_includes html, "<strong>bold</strong>"
    assert_includes html, "<table>"
    assert_match(/id="phd-notes-frame"[^>]*tabindex="0"/, html)
  end

  # The theme shows every element that holds a table as a block, which would keep a hidden note on screen.
  def test_only_the_chosen_note_is_shown_even_if_others_hold_tables
    write "#{NOTES}01 One.md", "x"
    build
    assert_match(/\.phd-notes-frame > \[hidden\] \{\s*display: none !important;/, html)
  end

  def test_headings_sit_below_the_page_title_and_have_unique_ids
    write "#{NOTES}01 One.md", "# Title\n\n## Overview\n\n[up](#overview)\n"
    write "#{NOTES}02 Two.md", "## Overview\n\n###### Deep\n"
    build
    refute_includes html, "<h1"
    assert_includes html, '<h3 id="phd-note-1-overview">'
    assert_includes html, '<h3 id="phd-note-2-overview">'
    assert_includes html, 'href="#phd-note-1-overview"'
    assert_includes html, "<h6"
  end

  def test_front_matter_and_liquid_in_a_note
    write "#{NOTES}01 One.md", "---\ntitle: x\n---\nText {{ site.title }}\n"
    build
    assert_includes html, "Text {{ site.title }}"
    refute_includes html, "title: x"
  end

  def test_names_with_symbols_are_escaped
    write "#{NOTES}01 A & B.md", "x"
    build
    assert_includes html, 'title="A &amp; B"'
  end

  def test_no_notes
    assert_empty notes
    refute_includes html, "phd-notes-frame"
  end

  def test_phd_page_shows_the_notes_then_the_library_and_nothing_after
    text = File.read(File.join(ROOT, "_pages/phd.md"), encoding: "UTF-8")
    assert_equal %w[phd_notes.liquid phd_research.liquid], text.scan(/{%-?\s*include\s+(\S+)/).flatten
    assert_match(/{% include phd_research.liquid %}\s*\z/, text)
  end

  def test_the_sites_own_notes_are_numbered
    files = Dir[File.join(ROOT, NOTES, "*.md")].map { |f| File.basename(f) }
    refute_empty files
    assert_empty files.grep_v(/\A\d+ /)
    numbers = files.map(&:to_i)
    assert_equal numbers.uniq, numbers
  end
end
