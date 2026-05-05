module Blog
  ROUTES = Marten::Routing::Map.draw do
    # Define application routes here.
    #
    # Learn more about routing in Marten at:
    # https://martenframework.com/docs/handlers-and-http/routing
    path "", BlogHandler, name: "index"
  end
end
