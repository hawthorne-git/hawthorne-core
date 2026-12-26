class FeaturedCarouselComponent < ViewComponent::Base

  # a featured placement's products, one at a time: its image on the left and its details on the right (ex: at the top of
  # the sewing kits page, see ListingPageComponent). nothing without any
  #
  # placement: the FeaturedPlacement, whose heading goes above each product's name
  # featured: its items showing now, each with its product, in order: [[item, product]]; preload the products' images
  # noun: what one of the products is called (ex: 'kit' for "View Kit")
  # details: a product's line below its description, given the product (ex: ->(kit) { 'Lap & Throw · 60″ × 72″' }); nil,
  # or returning nil, for none
  def initialize(placement:, featured:, noun:, details: nil)
    @placement = placement
    @featured = featured
    @noun = noun
    @details = details
  end

  def render? = @featured.any?

  # -----------------------------------------------------------------------------

  def name_for(item, product) = item.title || product.handle

  # the item's own copy, else the product's description up to its first blank line, cut short at a word
  def description_for(item, product)
    item.description || truncate(product.description.to_s.split(/\r?\n\s*\r?\n/).first.to_s.squish, length: 240, separator: ' ')
  end

  # the product's line below its description (nil without one)
  def details_for(product) = @details&.call(product).presence

  def product_path(product) = helpers.product_path(slug: product.url_slug)

end
