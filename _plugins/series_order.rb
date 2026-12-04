# frozen_string_literal: true

module Jekyll
  module SeriesOrder
    def series_order(posts)
      Array(posts).sort_by do |post|
        url = post.url.to_s.sub(%r{/\z}, "")
        [post.date, url]
      end
    end
  end
end

Liquid::Template.register_filter(Jekyll::SeriesOrder)
