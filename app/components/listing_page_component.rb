class ListingPageComponent < ViewComponent::Base

  # a product type's listing page (ex: sewing kits, thread, sample cards): its heading on a band across the page, then its
  # search, filter bar and product cards (see ProductFiltersComponent and ProductListComponent). anything given as its
  # content goes in the band, under the heading (ex: a FeaturedCarouselComponent, links to other listings)
  #
  # heading: the page's heading, which the no matches message also calls all of its products (ex: 'Sewing Kits' for "see
  #   all sewing kits")
  # url: the listing page's path
  # filter: a ProductFilter for the listing
  # products: the products to show (a page of the filter's, or all of them), with what ProductListComponent needs preloaded
  # logged_in: whether the shopper is signed in, so members see their member price
  # noun: what one of its products is called (ex: 'kit' for "99 kits" and "Show more kits")
  # search_placeholder: the search box's placeholder
  # more_path: the listing's next page, for the show more button; nil on the last page, or for a listing shown whole
  # details: a card's line below its name, given its product (see ProductListComponent); nil for none
  # filters: any other options for the filter bar (see ProductFiltersComponent, ex: { price_chip: false })
  def initialize(heading:, url:, filter:, products:, logged_in:, noun:, search_placeholder:, more_path: nil, details: nil,
                 filters: {})
    @heading = heading
    @url = url
    @filter = filter
    @products = products
    @logged_in = logged_in
    @noun = noun
    @search_placeholder = search_placeholder
    @more_path = more_path
    @details = details
    @filters = filters
  end

  # -----------------------------------------------------------------------------

  def nouns = @noun.pluralize

  # whether there are no products because of the search / filters (rather than none at all)
  def no_matches? = @filter.products.empty? && (@filter.searched? || @filter.any_selected?)

end
