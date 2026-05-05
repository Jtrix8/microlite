# Third party requirements.
require "marten"
require "marten_auth"
require "mysql"

# Configuration requirements.
require "../config/settings/base"
require "../config/settings/**"
require "../config/initializers/**"
require "../config/routes"

# Project requirements.
require "./emails/**"
require "./handlers/**"
require "./models/**"
require "./schemas/**"
require "./auth/app"
require "./blog/app"
