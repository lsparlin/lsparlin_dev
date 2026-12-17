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
