# frozen_string_literal: true

Jekyll::Hooks.register :site, :post_write do |site|
  docs = site.posts.docs.dup
  about = site.pages.find { |page| page.relative_path == "about.md" }
  docs << about if about

  rules = []
  docs.each do |doc|
    next if doc.data["external_url"]

    url = doc.url.to_s.sub(%r{/\z}, "")
    next if url.empty?

    dest = File.join(site.dest, url.delete_prefix("/") + ".txt")
    FileUtils.mkdir_p(File.dirname(dest))
    File.write(dest, File.read(doc.path))
    rules << "#{url}.md #{url}.txt 301"
  end

  write_blog_list(site)
  write_htb_list(site)
  rules << "/blog.md /blog.txt 301"
  rules << "/htb.md /htb.txt 301"

  redirects = File.join(site.dest, "_redirects")
  existing = File.exist?(redirects) ? File.read(redirects) : ""
  known = existing.each_line.map { |line| line.split.first }
  fresh = rules.reject { |rule| known.include?(rule.split.first) }
  next if fresh.empty?

  body = existing.strip
  body = body.empty? ? "" : body + "\n"
  File.write(redirects, body + fresh.join("\n") + "\n")
end

def write_blog_list(site)
  groups = [
    ["Protocols & DeFi", "protocols"],
    ["Cybersecurity", "cybersecurity"],
    ["HackTheBox", "htb"]
  ]
  lines = ["# Blog", ""]
  groups.each do |heading, section|
    posts = site.posts.docs.select { |post| post.data["section"] == section }
    posts.sort_by! { |post| -post.date.to_time.to_i }
    lines << "## #{heading}"
    lines << ""
    posts.each do |post|
      url = post.url.to_s.sub(%r{/\z}, "")
      lines << "- [#{post.data["title"]}](#{site.config["url"]}#{url})"
    end
    lines << ""
  end
  File.write(File.join(site.dest, "blog.txt"), lines.join("\n"))
end

def write_htb_list(site)
  posts = site.posts.docs.select { |post| post.data["category"] == "htb" || post.data["section"] == "htb" }
  posts.sort_by! { |post| -post.date.to_time.to_i }
  lines = ["# HTB Walk-Throughs", ""]
  posts.each do |post|
    url = post.url.to_s.sub(%r{/\z}, "")
    lines << "- [#{post.data["title"]}](#{site.config["url"]}#{url})"
  end
  lines << ""
  File.write(File.join(site.dest, "htb.txt"), lines.join("\n"))
end
