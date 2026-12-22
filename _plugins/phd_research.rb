# frozen_string_literal: true

# Lists the files dropped into the PhD research folders so the PhD page can show them
# without a hand-kept list:
#   assets/pdf/phd/*.pdf            -> site.data["phd_research"]["pdfs"]
#   assets/bibliography/phd/*.bib   -> site.data["phd_research"]["bib_files"] and ["bib_entries"]
# Rendered by _includes/phd_research.liquid. A .bib file that can't be parsed is still listed
# (with its raw-file link), so one bad file never breaks the build.

require "bibtex"
require "erb"

module PhdResearch
  PDF_DIR = "/assets/pdf/phd/"
  BIB_DIR = "/assets/bibliography/phd/"
  MAX_AUTHORS = 3

  class Generator < Jekyll::Generator
    safe true
    priority :lowest

    def generate(site)
      pdfs = files_in(site, PDF_DIR, ".pdf").map do |f|
        { "name" => f.name, "title" => title_from_filename(f.name), "url" => url_for(f), "size" => human_size(File.size(f.path)) }
      end

      bib_files = []
      entries = []
      files_in(site, BIB_DIR, ".bib").each do |f|
        parsed = parse_bib(f.path)
        # bibtex-ruby skips malformed entries with only a warning, so compare with a rough count of entries in the file.
        expected = File.read(f.path, encoding: "UTF-8").scrub.scan(/^\s*@(?!string|comment|preamble)\w+\s*[{(]/i).size
        error = parsed.nil? || parsed.size < expected
        Jekyll.logger.warn "PhD research:", "#{f.name}: read #{parsed&.size || 0} of #{expected} entries" if error
        bib_files << { "name" => f.name, "url" => url_for(f), "count" => parsed&.size || 0, "error" => error }
        entries.concat(parsed || [])
      end

      site.data["phd_research"] = {
        "pdfs" => pdfs.sort_by { |p| p["title"].downcase },
        "bib_files" => bib_files,
        "bib_entries" => dedupe(entries).sort_by { |e| [e["sort_key"], e["year"].to_s] },
      }
    end

    private

    def files_in(site, dir, ext)
      site.static_files.select do |f|
        File.dirname(f.relative_path) + "/" == dir && File.extname(f.name).casecmp?(ext)
      end.sort_by(&:name)
    end

    # Encode each path segment so file names with spaces or accents still link correctly.
    def url_for(file)
      file.relative_path.split("/").map { |seg| ERB::Util.url_encode(seg) }.join("/")
    end

    def title_from_filename(name)
      File.basename(name, ".*").tr("_-", "  ").squeeze(" ").strip
    end

    def human_size(bytes)
      return "#{bytes} B" if bytes < 1024
      return format("%.0f KB", bytes / 1024.0) if bytes < 1024 * 1024

      format("%.1f MB", bytes / (1024.0 * 1024))
    end

    def parse_bib(path)
      bib = BibTeX.open(path, filter: :latex)
      bib.data.select { |item| item.is_a?(BibTeX::Entry) }.map { |entry| entry_hash(entry) }
    rescue StandardError => e
      Jekyll.logger.warn "PhD research:", "could not read #{File.basename(path)} (#{e.class}: #{e.message})"
      nil
    end

    def clean(value)
      return "" if value.nil?

      value.to_s.gsub(/[{}]/, "").gsub(/\s+/, " ").strip
    end

    def field(entry, name)
      entry.field?(name) ? clean(entry[name]) : ""
    end

    def authors(entry)
      names = entry.author || entry.editor
      return [] if names.nil?

      names.map do |n|
        next clean(n.to_s) unless n.respond_to?(:last)

        last = [clean(n.von), clean(n.last)].reject(&:empty?).join(" ")
        initials = clean(n.first).split(/[\s-]+/).reject(&:empty?).map { |p| "#{p[0]}." }.join(" ")
        initials.empty? ? last : "#{last}, #{initials}"
      end
    end

    def entry_hash(entry)
      names = authors(entry)
      shown = names.size > MAX_AUTHORS ? "#{names.first(MAX_AUTHORS).join(', ')} et al." : names.join(", ")
      doi = field(entry, :doi).sub(%r{\Ahttps?://(dx\.)?doi\.org/}i, "")
      url = field(entry, :url)
      link = url.empty? ? (doi.empty? ? "" : "https://doi.org/#{doi}") : url
      venue = %i[journal booktitle publisher howpublished school institution].map { |k| field(entry, k) }.find { |v| !v.empty? }.to_s
      venue = "" if venue.start_with?("\\url")
      title = field(entry, :title)

      {
        "key" => entry.key.to_s,
        "type" => entry.type.to_s,
        "title" => title.empty? ? entry.key.to_s : title,
        "authors" => shown,
        "year" => field(entry, :year),
        "venue" => venue,
        "doi" => doi,
        "link" => link,
        "note" => field(entry, :annote).empty? ? field(entry, :note) : field(entry, :annote),
        "sort_key" => (names.first || title).downcase,
      }
    end

    # The same work dropped in two .bib files is shown once.
    def dedupe(entries)
      entries.uniq { |e| [e["doi"].downcase, e["link"].downcase, e["doi"].empty? && e["link"].empty? ? e["key"] : ""] }
    end
  end
end
