module Blog
    class BlogHandler < Marten::Handler
      def get
        render "index.html"
      end
    end
end