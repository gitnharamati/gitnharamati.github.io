# frozen_string_literal: true

# Renders the Markdown notes in assets/MD/phd/ for the frame on the PhD page, so a new file shows up by itself:
#   assets/MD/phd/*.md  -> site.data["phd_notes"], ordered by the number at the start of the file name
# Files without a number come last and get the next free numbers. Shown by _includes/phd_notes.liquid.

module PhdNotes
  DIR = "assets/MD/phd"
  FRONT_MATTER = /\A---\s*\n.*?\n---\s*\n/m

  class Generator < Jekyll::Generator
    safe true

    def generate(site)
      markdown = site.find_converter_instance(Jekyll::Converters::Markdown)
      last = 0
      used = Hash.new(0)
      site.data["phd_notes"] = files(site).map do |path|
        name = File.basename(path, ".*")
        number = name[/\A\d+/]&.to_i || (last + 1)
        last = number
        used[number] += 1
        id = "phd-note-#{number}#{"-#{used[number]}" if used[number] > 1}"
        text = File.read(path, encoding: "bom|utf-8").gsub("\r\n", "\n").sub(FRONT_MATTER, "")
        { "number" => number, "id" => id, "title" => title(name), "html" => fit_in_page(markdown.convert(text), id) }
      end
    end

    private

    def files(site)
      Dir[File.join(site.source, DIR, "*")].select { |f| File.extname(f).casecmp?(".md") }.sort_by do |f|
        name = File.basename(f)
        [name[/\A\d+/]&.to_i || Float::INFINITY, name.downcase]
      end
    end

    def title(name)
      stripped = name.sub(/\A\d+[\s._-]*/, "")
      stripped.empty? ? name : stripped
    end

    # Headings go one level down (the page title is the h1), and heading ids get the note's id in front,
    # because several notes have the same headings ("Overview").
    def fit_in_page(html, id)
      ids = html.scan(/<h[1-6][^>]*\sid="([^"]+)"/).flatten
      html = html.gsub(%r{<(/?)h([1-6])(?=[\s>])}) { "<#{Regexp.last_match(1)}h#{[Regexp.last_match(2).to_i + 1, 6].min}" }
      html = html.gsub(/(<h[1-6][^>]*\sid=")/) { "#{Regexp.last_match(1)}#{id}-" }
      html.gsub(/href="#([^"]+)"/) { ids.include?(Regexp.last_match(1)) ? "href=\"##{id}-#{Regexp.last_match(1)}\"" : Regexp.last_match(0) }
    end
  end
end
