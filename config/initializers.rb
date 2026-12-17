# Templates and content are UTF-8 (em dashes, curly quotes). Read them that way
# even when the build environment has no UTF-8 locale: Railway's build
# container doesn't set LANG, so Ruby would otherwise default to US-ASCII and
# fail on `_head.erb`.
Encoding.default_external = Encoding::UTF_8

Bridgetown.configure do |config|
  url "https://lewismsparlin.com"
  template_engine "erb"
  timezone "America/Chicago"
  permalink "simple"

  # Copy `src/_headers` (response headers for Railway Websites) into the
  # output. Bridgetown skips underscore files unless they're listed here; keep
  # its defaults, which already include `_redirects`.
  config.include << "_headers"
end
