class ProductListComponent < ViewComponent::Base

  # responsive widths (css pixels) requested from cloudflare for a product card image
  IMAGE_WIDTHS = [320, 480, 640].freeze

  # the card image's sizes attribute: 2 columns on phones, otherwise 300px cards (see .product-list__grid)
  IMAGE_SIZES = '(max-width: 640px) 50vw, 300px'

  # products: preload product_images: { image: :image_type } and
  # supplier_product_profile: [:supplier, :supplier_product_profile_prices] to avoid a query per product
  # logged_in: whether the shopper is signed in, so members see their member price
  # more_path: the listing's next page, which a Load more link below the cards adds to them (opens without javascript);
  # nil on the last page, or for a listing shown whole
  # total: how many products the whole listing has, shown below the cards as how many of them are showing (ex: Showing
  # 60 of 7,077 threads), which Load more keeps up to date; nil to leave it out
  # noun: what the products are called in that line (ex: threads)
  # more_text: the Load more link's text, given with total to count the products in it in place of the Showing line
  # (ex: 'Show more kits' for "Show more kits (24 of 99)"); nil for Load more
  # details: a card's line below its name, given its product (ex: ->(kit) { 'Lap & Throw · 60″ × 72″' }); nil, or
  # returning nil, for none
  # photos: whether a card with more than one photo (its main, then additional images) has arrows on hover to flip
  # through them
  # heart: whether a card has a heart below its photo, to save it (it toggles, but isn't saved anywhere yet)
  # cart_button: whether the card's quick view opens from a cart button (add to cart from the quick view) rather than
  # the plus
  def initialize(products:, logged_in:, more_path: nil, total: nil, noun: 'products', more_text: nil, details: nil,
                 photos: false, heart: false, cart_button: false)
    @products = products
    @logged_in = logged_in
    @more_path = more_path
    @total = total
    @noun = noun
    @more_text = more_text if total
    @details = details
    @photos = photos
    @heart = heart
    @cart_button = cart_button
  end

  # -----------------------------------------------------------------------------

  # the regular hawthorne price
  def regular_price(product) = product.hawthorne_price(hawthorne)

  # the lowest price this shopper sees (sale / member price when it applies)
  def shopper_price(product) = product.price_for_shopper(logged_in: @logged_in, hawthorne:)

  # a product's main image, sized for its card ("No image" when it has none)
  def image_for(product, image = product.main_image)
    render ImageComponent.new(image:, widths: IMAGE_WIDTHS, sizes: IMAGE_SIZES, alt: image&.alt_text.presence || product.handle,
                              empty: tag.div('No image', class: 'product-card__no-image'))
  end

  # the photos a card flips through with its arrows: its main image, then its additional images (just the main one
  # without photos)
  def photos_for(product)
    return [product.main_image] unless @photos
    [product.main_image, *product.additional_images].compact.presence || [nil]
  end

  def product_path(product) = helpers.product_path(slug: product.url_slug)

  # the card's line below its name (nil without one)
  def details_for(product) = @details&.call(product).presence

  # the quick view <dialog>'s id, which the card's plus button opens
  def quick_view_id(product) = "quick-view-#{product.token}"

  # where the quick view fetches its details from when it first opens; the app's product_quick_view route
  def quick_view_path(product) = helpers.product_quick_view_path(slug: product.url_slug)

  # -----------------------------------------------------------------------------

  private

  def hawthorne = Marketplace.hawthorne

end
