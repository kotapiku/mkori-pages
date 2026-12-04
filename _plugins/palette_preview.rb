Jekyll::Hooks.register :site, :post_read do |site|
  next unless Jekyll.env == "development"

  preview = Jekyll::Page.new(site, site.source, "", "README.md")
  preview.data["permalink"] = "/preview-background.html"
  preview.data["palette_preview"] = true
  site.pages << preview
end
