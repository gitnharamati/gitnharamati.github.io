# frozen_string_literal: true

# Lists the files dropped into the PhD research folders so the PhD page can show them
# without a hand-kept list:
#   assets/pdf/phd/*.pdf            -> site.data["phd_research"]["pdfs"]
#   assets/bibliography/phd/*.bib   -> site.data["phd_research"]["bib_files"] and ["bib_entries"]
# Rendered by _includes/phd_research.liquid. A .bib file that can't be parsed is still listed
# (with its raw-file link), so one bad file never breaks the build.
#
# Rights check: each PDF's first and last pages are read with pdftotext (poppler-utils). A PDF whose
# text has a clear reserved-rights notice ("all rights reserved", "exclusively licensed", "under
# exclusive licence to") and no Creative Commons / open-access notice is left out of the published
# site and listed in the Bibliography tab instead, linked by its DOI when the PDF names one.
# PDFs with no readable text (scans) or no notice are listed as usual. The file stays in the
# repository either way.

require "bibtex"
require "erb"
require "open3"
require "timeout"

module PhdResearch
  PDF_DIR = "/assets/pdf/phd/"
  BIB_DIR = "/assets/bibliography/phd/"
  MAX_AUTHORS = 3
  FIRST_PAGES = 8
  LAST_PAGES = 3

  RESTRICTED = /all\s+rights\s+(?:are\s+)?(?:solely\s+and\s+)?exclusively\s+licen[cs]ed|under\s+(?:an\s+)?exclusive\s+licen[cs]e\s+to|all\s+rights\s+reserved/i
  OPEN = /creative\s+commons|open\s+access\s+this\s+(?:article|book|chapter)|licensed\s+under\s+(?:a\s+|the\s+)?cc[\s-]by|\bcc[\s-]by(?:[\s-](?:nc|sa|nd))*[\s-]\d/i

  class Generator < Jekyll::Generator
    safe true
    # Runs before jekyll-sitemap (:lowest), so a withheld PDF stays out of the sitemap too.
    priority :low

    def generate(site)
      @tools = tools_available?
      Jekyll.logger.warn "PhD research:", "pdftotext not found; PDFs are listed without a rights check" unless @tools

      pdfs = []
      withheld = []
      files_in(site, PDF_DIR, ".pdf").each do |f|
        info = rights_info(f.path)
        if info[:restricted]
          site.static_files.delete(f)
          withheld << withheld_entry(f, info)
          Jekyll.logger.warn "PhD research:", "#{f.name}: rights notice found, kept off the site and listed in Bibliography"
        else
          pdfs << { "name" => f.name, "title" => title_from_filename(f.name), "url" => url_for(f), "size" => human_size(File.size(f.path)) }
        end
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
        "withheld" => withheld.map { |w| w["file"] },
        "bib_files" => bib_files,
        # .bib entries come first, so a hand-written entry wins over one made from a withheld PDF.
        "bib_entries" => dedupe(entries + withheld).sort_by { |e| [e["sort_key"], e["year"].to_s] },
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

    # A trailing ISBN or Springer article number in the file name is left out of the link text.
    def title_from_filename(name)
      File.basename(name, ".*").sub(/[\s_-]+(?:97[89][\d-]{10,16}|s\d{5}-\d{3}-\d{5}-[\dx])\z/i, "").tr("_-", "  ").squeeze(" ").strip
    end

    def human_size(bytes)
      return "#{bytes} B" if bytes < 1024
      return format("%.0f KB", bytes / 1024.0) if bytes < 1024 * 1024

      format("%.1f MB", bytes / (1024.0 * 1024))
    end

    # --- Rights check -------------------------------------------------------------------------

    def tools_available?
      %w[pdftotext pdfinfo].all? do |tool|
        ENV["PATH"].to_s.split(File::PATH_SEPARATOR).any? { |dir| File.executable?(File.join(dir, tool)) }
      end
    end

    def run(*cmd)
      out = +""
      Timeout.timeout(60) do
        out, _status = Open3.capture2(*cmd, err: File::NULL)
      end
      out.force_encoding("UTF-8").scrub
    rescue StandardError
      ""
    end

    def pdf_info(path)
      run("pdfinfo", path).each_line.with_object({}) do |line, h|
        key, value = line.split(":", 2)
        h[key.strip] = value.to_s.strip if key && value
      end
    end

    def rights_info(path)
      return { restricted: false } unless @tools

      meta = pdf_info(path)
      pages = meta["Pages"].to_i
      front = run("pdftotext", "-q", "-f", "1", "-l", FIRST_PAGES.to_s, path, "-")
      back = pages > FIRST_PAGES ? run("pdftotext", "-q", "-f", [pages - LAST_PAGES + 1, FIRST_PAGES + 1].max.to_s, "-l", pages.to_s, path, "-") : ""
      text = "#{front}\n#{back}"
      restricted = text.match?(RESTRICTED) && !text.match?(OPEN)
      { restricted: restricted, meta: meta, front: front }
    end

    def withheld_entry(file, info)
      front = info[:front].to_s
      meta = info[:meta] || {}
      doi = front[%r{doi\.org/(10\.\d{4,9}/[^\s"<>]+)}i, 1] || front[/\bdoi:?\s*(10\.\d{4,9}\/[^\s"<>]+)/i, 1]
      doi = doi&.sub(/[.,;)\]]+\z/, "").to_s
      notice = front[/©.{0,200}/m].to_s
      year = notice[/\b(19|20)\d{2}\b/].to_s
      publisher = notice[/licen[cs]e\s+to\s+(.+?)(?:\s+(?:AG|GmbH|Ltd|Inc|Pte|B\.V\.|LLC)\b|[,.]|\n\n)/mi, 1].to_s.gsub(/\s+/, " ").strip
      publisher = "Springer" if publisher.start_with?("Springer")
      title = meta["Title"].to_s.strip
      title = title_from_filename(file.name) if title.empty?
      names = meta["Author"].to_s.split(/\s*(?:·|;|,|\band\b)\s*/).map(&:strip).reject(&:empty?)
      shown = names.size > MAX_AUTHORS ? "#{names.first(MAX_AUTHORS).join(', ')} et al." : names.join(", ")

      {
        "key" => file.name,
        "type" => "withheld",
        "title" => title,
        "authors" => shown,
        "year" => year,
        "venue" => publisher,
        "doi" => doi,
        "link" => doi.empty? ? "" : "https://doi.org/#{doi}",
        "note" => "",
        "sort_key" => (names.first ? names.first.split.last.to_s : title).downcase,
        "file" => file.name,
      }
    end

    # --- BibTeX -------------------------------------------------------------------------------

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
      shown += " (Eds.)" if !entry.author && entry.editor && !shown.empty?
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

    # The same work listed twice (two .bib files, or a .bib entry and a withheld PDF) is shown once:
    # matched by DOI, else by link, else by key.
    def dedupe(entries)
      entries.uniq do |e|
        if !e["doi"].to_s.empty? then "doi:#{e['doi'].downcase}"
        elsif !e["link"].to_s.empty? then "link:#{e['link'].downcase}"
        else "key:#{e['key']}"
        end
      end
    end
  end
end
