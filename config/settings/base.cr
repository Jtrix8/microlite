Marten.configure do |config|
  config.auth.user_model = Auth::User

  # IMPORTANT: please ensure that the secret key value is kept secret!
  config.secret_key = "__insecure_e4cd94b71acd3a5cf8e9d061cf31420b7bcced827fee0549b38e0f2a51b32ca1__"

  # Installed applications
  # https://martenframework.com/docs/development/reference/settings#installed_apps
  config.installed_apps = [
    Auth::App,
    Blog::App
  ] of Marten::Apps::Config.class

  # Application middlewares
  # https://martenframework.com/docs/development/reference/settings#middleware
  config.middleware = [
    Marten::Middleware::Session,
    Marten::Middleware::Flash,
    Marten::Middleware::GZip,
    Marten::Middleware::XFrameOptions,
    Marten::Middleware::ReferrerPolicy,
    MartenAuth::Middleware
  ]

  # Databases
  # https://martenframework.com/docs/development/reference/settings#database-settings
  config.database do |db| # ameba:disable Naming/BlockParameterName
    db.backend = :mysql
    db.name = "xcvideos_data"
    db.host = "localhost"
    db.user = "xentek"
    db.password = "magisTrate$417*862&48"
  end

  # Templates context producers
  # https://martenframework.com/docs/development/reference/settings#context_producers
  config.templates.context_producers = [
    Marten::Template::ContextProducer::Request,
    Marten::Template::ContextProducer::Flash,
    Marten::Template::ContextProducer::Debug,
    Marten::Template::ContextProducer::I18n,
  ]
end
