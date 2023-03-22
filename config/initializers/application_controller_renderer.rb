# Be sure to restart your server when you modify this file.

# ActiveSupport::Reloader.to_prepare do
#   ApplicationController.renderer.defaults.merge!(
#     http_host: 'example.org',
#     https: false
#   )
# end
#
# Monkey Patch File.exists? ( Ruby 3.2 )
class File
	def self.exists?(filename)
		self.exist?(filename)
	end
end
