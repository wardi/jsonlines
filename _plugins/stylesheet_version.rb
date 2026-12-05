require "digest"
require "uri"

module StylesheetVersion
  def stylesheet_version(url)
    uri = URI.parse(url)
    return url if uri.host || uri.scheme

    site = @context.registers[:site]
    file = site.static_files.find { |static_file| static_file.relative_path == uri.path }
    raise "Stylesheet not found: #{url}" unless file

    version = Digest::SHA256.file(file.path).hexdigest[0, 16]
    uri.query = [uri.query, "v=#{version}"].compact.join("&")
    uri.to_s
  end
end

Liquid::Template.register_filter(StylesheetVersion)
