# frozen_string_literal: true

# Markdown twins for AI assistants and agents.
#
# After the site is written, this writes a plain Markdown copy of every shop
# page, rubric page and text page next to its HTML:
#   /haus-und-garten/sigg/       -> /haus-und-garten/sigg/index.md
#   /ueber-uns                   -> /md/ueber-uns.md
#   /                            -> /index.md
# plus /llms-full.txt, all shop pages in one file.
#
# The HTML pages point to their twin with <link rel="alternate" type="text/markdown">
# (see _includes/seo-head.html, which must use the same path rule as twin_path).
# Twins are not in the sitemap and are served with X-Robots-Tag: noindex
# (see .htaccess), so they never compete with the HTML pages in search.

require "fileutils"
require "yaml"

module MarkdownTwins
  module_function

  # Pages without a trailing slash (/ueber-uns) get their twin in /md/: a
  # /ueber-uns.md next to ueber-uns.html would be picked by Apache MultiViews
  # for /ueber-uns and served instead of the HTML.
  def twin_path(url)
    url.end_with?("/") ? "#{url}index.md" : "/md#{url}.md"
  end

  def absolute(site, url)
    "#{site.config['url']}#{url}"
  end

  # Front-matter-free source body, without Liquid and kramdown attribute lists.
  def source_body(path)
    raw = File.read(path, encoding: "UTF-8")
    raw = raw.sub(/\A---\s*\n.*?\n---\s*\n/m, "")
    raw = raw.gsub(/\{%\s*raw\s*%\}.*?\{%\s*endraw\s*%\}/m, "")
    raw = raw.gsub(/\{\{\s*layout\.websiteTitle\s*\}\}/, "gutes Gewissen")
    raw = raw.gsub(/\{%.*?%\}/m, "").gsub(/\{\{.*?\}\}/m, "")
    raw = raw.gsub(/\{:[^}]*\}/, "")
    raw.gsub(/\n{3,}/, "\n\n").strip
  end

  def clean(text)
    text.to_s.gsub(/\s+/, " ").strip
  end

  def date_of(doc)
    lm = doc.data["last_modified_at"]
    time = lm.respond_to?(:to_liquid) ? lm.to_liquid : lm
    time ||= doc.data["date"]
    time.respond_to?(:strftime) ? time.strftime("%Y-%m-%d") : nil
  end

  def header(fields)
    fields.compact.reject { |_, v| v.respond_to?(:empty?) && v.empty? }.to_yaml.sub(/\A---\n/, "---\n") + "---\n\n"
  end

  def list_section(title, items)
    return "" if items.nil? || items.empty?

    "## #{title}\n\n" + Array(items).map { |i| "- #{clean(i)}" }.join("\n") + "\n\n"
  end

  def partner_ended?(doc)
    doc.data["targetUrl"].to_s.strip.start_with?("../")
  end

  def shop_twin(site, doc)
    d = doc.data
    rubric_url = "/#{Array(d['categories']).first}/"
    out = header(
      "title" => d["title"],
      "url" => absolute(site, doc.url),
      "type" => "Shop-Vorstellung",
      "rubric" => d["rubric"],
      "rubric_url" => absolute(site, rubric_url),
      "description" => clean(d["shortDescription"]),
      "tags" => d["tags"],
      "author" => d["author"] || site.config["author"],
      "published" => doc.date.strftime("%Y-%m-%d"),
      "modified" => date_of(doc),
      "language" => "de"
    )
    out << "# #{d['title']}"
    out << " – #{d['slogan']}" if d["slogan"]
    out << "\n\n#{clean(d['shortDescription'])} #{clean(d['description'])}".rstrip + "\n\n"
    if partner_ended?(doc)
      out << "_Hinweis: Diese Seite verlinkt derzeit nicht direkt zum Shop. " \
             "Ähnliche Shops in der Rubrik [#{d['rubric']}](#{absolute(site, rubric_url)})._\n\n"
    end
    out << source_body(doc.path) << "\n\n"
    out << list_section("Zahlungsoptionen", d["payments"])
    out << list_section("Versandoptionen", d["shippings"])
    out << list_section("Kontakt", d["contact"])
    out << "Quelle: #{absolute(site, doc.url)}\n"
    out
  end

  def shops_in(site, rubric_title)
    site.posts.docs.select { |p| p.data["rubric"].to_s.include?(rubric_title) }
  end

  def shop_line(site, post)
    "- [#{post.data['title']}](#{absolute(site, post.url)}): #{clean(post.data['shortDescription'] || post.data['slogan'])}"
  end

  def rubric_twin(site, doc)
    d = doc.data
    shops = shops_in(site, d["title"])
    out = header(
      "title" => "#{d['title']} – nachhaltige Online-Shops",
      "url" => absolute(site, doc.url),
      "type" => "Rubrik",
      "description" => clean(d["shortDescription"]),
      "shops" => shops.size,
      "language" => "de"
    )
    out << "# #{d['title']}\n\n"
    out << "#{clean(d['headline'])}\n\n" if d["headline"]
    out << "#{clean(d['description'])}\n\n"
    out << "## Nachhaltige Anbieter in der Rubrik #{d['title']}\n\n"
    out << shops.map { |p| shop_line(site, p) }.join("\n") << "\n\n"
    out << "Quelle: #{absolute(site, doc.url)}\n"
    out
  end

  def page_twin(site, page)
    d = page.data
    out = header(
      "title" => d["title"],
      "url" => absolute(site, page.url),
      "description" => clean(d["description"]),
      "language" => "de"
    )
    out << "# #{d['title']}\n\n"
    out << "#{clean(d['slogan'])}\n\n" if d["slogan"]
    out << "#{clean(d['description'])}\n\n" if d["description"]
    out << source_body(page.path) << "\n\n"
    out << "Quelle: #{absolute(site, page.url)}\n"
    out
  end

  def home_twin(site, page)
    d = page.data
    out = header(
      "title" => site.config["title"],
      "url" => absolute(site, "/"),
      "description" => clean(site.config["description"]),
      "language" => "de"
    )
    out << "# #{site.config['title']}\n\n#{clean(d['slogan'])}\n\n#{clean(d['description'])}\n\n"
    out << "## Rubriken\n\n"
    site.collections["rubrics"].docs.each do |r|
      out << "- [#{r.data['title']}](#{absolute(site, r.url)}): #{clean(r.data['shortDescription'])} " \
             "(#{shops_in(site, r.data['title']).size} Shops)\n"
    end
    out << "\nMehr: [Über uns](#{absolute(site, '/ueber-uns')}), " \
           "[Übersicht für KI-Assistenten](#{absolute(site, '/llms.txt')}), " \
           "[alle Shop-Texte](#{absolute(site, '/llms-full.txt')})\n"
    out
  end

  def write(site, url, text)
    path = File.join(site.dest, twin_path(url))
    FileUtils.mkdir_p(File.dirname(path))
    File.write(path, text, encoding: "UTF-8")
  end

  def indexable?(item)
    !item.data["robots"].to_s.include?("noindex") && item.data["sitemap"] != false
  end
end

Jekyll::Hooks.register :site, :post_write do |site|
  shops = site.posts.docs.select { |d| MarkdownTwins.indexable?(d) }
  shops.each { |doc| MarkdownTwins.write(site, doc.url, MarkdownTwins.shop_twin(site, doc)) }

  site.collections["rubrics"].docs.each do |doc|
    MarkdownTwins.write(site, doc.url, MarkdownTwins.rubric_twin(site, doc))
  end

  site.pages.each do |page|
    next unless page.html? && MarkdownTwins.indexable?(page)

    if page.url == "/"
      MarkdownTwins.write(site, "/", MarkdownTwins.home_twin(site, page))
    elsif page.data["layout"] == "page"
      MarkdownTwins.write(site, page.url, MarkdownTwins.page_twin(site, page))
    end
  end
  site.collections["pages"].docs.each do |page|
    next unless page.data["layout"] == "page" && MarkdownTwins.indexable?(page)

    MarkdownTwins.write(site, page.url, MarkdownTwins.page_twin(site, page))
  end

  full = +"# #{site.config['title']} – alle Shop-Vorstellungen\n\n"
  full << "> #{MarkdownTwins.clean(site.config['description'])}\n\n"
  full << "Übersicht: #{MarkdownTwins.absolute(site, '/llms.txt')}\n\n"
  site.collections["rubrics"].docs.each do |rubric|
    full << "\n# Rubrik: #{rubric.data['title']}\n\n#{MarkdownTwins.clean(rubric.data['description'])}\n\n"
    MarkdownTwins.shops_in(site, rubric.data["title"]).each do |doc|
      next unless MarkdownTwins.indexable?(doc)

      body = MarkdownTwins.shop_twin(site, doc).sub(/\A---\n.*?\n---\n\n/m, "")
      full << body.gsub(/^# /, "## ").gsub(/^## (Zahlungs|Versand|Kontakt)/, '### \1') << "\n---\n\n"
    end
  end
  File.write(File.join(site.dest, "llms-full.txt"), full, encoding: "UTF-8")
end
