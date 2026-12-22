# frozen_string_literal: true

# Shared test setup. The tests build small throwaway sites in a temporary folder with this site's own
# plugin, includes and pages. They never write to the repository and never use the network.

require "minitest/autorun"
require "bibtex"
require "fileutils"
require "jekyll"
require "json"
require "tmpdir"
require "yaml"

ROOT = File.expand_path("..", __dir__)
require File.join(ROOT, "_plugins", "phd_research")

Jekyll.logger.log_level = :error
BibTeX.log.level = Logger::FATAL if BibTeX.respond_to?(:log)

# Stand-ins for what theme gems provide, so the tests need only Jekyll and bibtex-ruby.
module StubFilters
  def bust_file_cache(path) = path
end

class StubTag < Liquid::Tag
  def render(_context) = ""
end

Liquid::Template.register_filter(StubFilters)
Liquid::Template.register_tag("social_links", StubTag) unless Liquid::Template.tags["social_links"]

module SiteHelper
  def setup
    @dir = Dir.mktmpdir("site-tests-")
  end

  def teardown
    FileUtils.remove_entry(@dir)
  end

  # Writes a file into the throwaway site.
  def write(path, content)
    full = File.join(@dir, path)
    FileUtils.mkdir_p(File.dirname(full))
    File.binwrite(full, content)
    full
  end

  # Copies files from the repository into the throwaway site.
  def use(*paths)
    paths.each { |p| write(p, File.binread(File.join(ROOT, p))) }
  end

  # Builds the throwaway site; read a finished page with page("phd/index.html").
  def build(config = {})
    @site = Jekyll::Site.new(
      Jekyll.configuration(
        {
          "source" => @dir, "destination" => File.join(@dir, "_site"), "plugins_dir" => File.join(@dir, "none"),
          "include" => ["_pages"], "disable_disk_cache" => true, "quiet" => true, "title" => "Test",
        }.merge(config)
      )
    )
    @site.process
    @site
  end

  def page(path)
    File.read(File.join(@dir, "_site", path), encoding: "UTF-8")
  end

  def published?(path)
    File.exist?(File.join(@dir, "_site", path))
  end

  # A real, minimal PDF. `pages` is one text, or a list with one text per page.
  def pdf(pages, title: nil, author: nil)
    pages = [pages] if pages.is_a?(String)
    objects = []
    kids = pages.each_index.map { |i| "#{4 + (i * 2)} 0 R" }.join(" ")
    objects << "<< /Type /Catalog /Pages 2 0 R >>"
    objects << "<< /Type /Pages /Kids [#{kids}] /Count #{pages.size} >>"
    objects << "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>"
    pages.each_with_index do |text, i|
      lines = text.encode("Windows-1252").b.split("\n").map { |l| "(#{l.gsub(/[()\\]/) { |c| "\\#{c}" }}) Tj T*" }
      stream = "BT /F1 9 Tf 12 TL 40 740 Td #{lines.join(' ')} ET".b
      objects << "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 900 800] /Contents #{5 + (i * 2)} 0 R " \
                 "/Resources << /Font << /F1 3 0 R >> >> >>"
      objects << ("<< /Length #{stream.bytesize} >>\nstream\n".b + stream + "\nendstream".b)
    end
    info = [("/Title (#{title})" if title), ("/Author (#{author})" if author)].compact.join(" ")
    objects << "<< #{info} >>"

    out = "%PDF-1.4\n".b
    offsets = objects.each_with_index.map do |body, i|
      at = out.bytesize
      out << "#{i + 1} 0 obj\n".b << body.b << "\nendobj\n".b
      at
    end
    xref = out.bytesize
    out << "xref\n0 #{objects.size + 1}\n0000000000 65535 f \n".b
    offsets.each { |o| out << format("%010d 00000 n \n", o).b }
    out << "trailer << /Size #{objects.size + 1} /Root 1 0 R /Info #{objects.size} 0 R >>\nstartxref\n#{xref}\n%%EOF\n".b
  end
end
