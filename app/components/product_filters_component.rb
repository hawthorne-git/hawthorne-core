class ProductFiltersComponent < ViewComponent::Base

  # the filter bar above a product listing: filter (not wired up yet), type (when the filter has one), quilt size (while
  # quilt is the selected type), difficulty (when the filter has one), supplier, thread line (while a supplier with lines
  # is selected), package (while a line with packages is selected), price range and stock dropdowns, then
  # the item count and sort by (not wired up yet) on the right. the dropdowns submit a get form back to the listing.
  # with search, a search box goes above the bar; it submits q, which the listing turns into params (see ProductSearch)
  # the page marks the element holding the bar and its products with data-product-listing, so filters update just it,
  # without reloading the page (see the component's script)
  #
  # filter: a ProductFilter for the listing
  # url: the listing page's path, which the form submits to
  # search: whether to show the search box
  # search_example: what the search box's placeholder suggests searching for (ex: 'a lap quilt kit in stock')
  # price_chip: whether the price range filter (with on sale) has a dropdown in the filter bar; without one it's only in
  #   the filter drawer, opened by the filter button
  # stock_chip: whether the stock filter has a dropdown in the filter bar; without one it's only in the filter drawer
  #   (for a listing whose products are nearly all in stock)
  # sale: whether the price range filter has on sale (for a listing whose products are never on sale)
  # price_ranges: whether the price range filter in the filter drawer has the preset price ranges; without them it's
  #   just the custom min / max boxes (for a listing whose prices are all low)
  # price_step: how much the custom price boxes' up / down arrows change the price, in dollars (nil for 1); any price
  #   can still be typed
  # supplier_filter: whether there's a supplier filter; without one (for a listing of one supplier's products, ex:
  #   /aspo-thread, whose controller always selects that supplier) it has no dropdown, its drawer section is hidden,
  #   and it's left out of the listing's urls
  def initialize(filter:, url:, search: false, search_example: 'a lap quilt kit in stock', price_chip: true,
                 stock_chip: true, sale: true, price_ranges: true, price_step: nil, supplier_filter: true)
    @filter = filter
    @url = url
    @search = search
    @search_example = search_example
    @price_chip = price_chip
    @stock_chip = stock_chip
    @sale = sale
    @price_ranges = price_ranges
    @price_step = price_step
    @supplier_filter = supplier_filter
  end

  # -----------------------------------------------------------------------------

  # a dropdown's button label, with how many of its options are selected (ex: "Supplier (2)")
  def label(text, selected)
    selected.empty? ? text : "#{text} (#{selected.size})"
  end

  # this listing's url with the given changes to its params (ex: a different sort), keeping the rest; without a supplier
  # filter, not its supplier, which the listing always selects
  def listing_path(**changes)
    changes[:supplier] = nil unless @supplier_filter
    query = @filter.params_with(**changes).to_query
    query.empty? ? @url : "#{@url}?#{query}"
  end

  # this listing's url with the search and every filter cleared, keeping only the sort (unless it's a search's own sort,
  # ex: best match). a search's AI answer picks filters too (ex: "thick aurifil" picks a thickness and a supplier), so
  # clearing the search clears them, and clearing the filters clears the search
  def cleared_path
    listing_sorts = @filter.sorts.keys - ProductFilter::SEARCH_SORTS.keys
    sort = @filter.sort if listing_sorts.include?(@filter.sort) && @filter.sort != listing_sorts.first
    sort ? "#{@url}?#{{ sort: }.to_query}" : @url
  end

  # whether there's a filter to clear (for Clear all); without a supplier filter, not its supplier, which the listing
  # always selects
  def clearable? = @supplier_filter ? @filter.any_selected? : @filter.any_selected_besides_supplier?

  # the given params as hidden fields, so applying a filter keeps them (ex: the search's search, keywords and sku)
  def hidden_fields(*keys)
    fields = @filter.params_with.slice(*keys).flat_map do |key, value|
      name = value.is_a?(Array) ? "#{key}[]" : key
      Array(value).map { |item| hidden_field_tag(name, item, id: nil) }
    end
    safe_join(fields)
  end

  # what the search narrowed by beyond the filter chips: its keywords, with their related words to show on hover
  # (ex: ['“ocean”', 'Also matches: nautical, beach'])
  def search_details
    @filter.keyword_groups.map { |word, related| ["“#{word}”", ("Also matches: #{related.join(', ')}" if related.any?)] }
  end

  # the price range button's label: on sale when it's checked, then the custom price when there is one (ex: "Price
  # Range: On Sale, Up to $90"), else how many price ranges are checked (ex: "Price Range (2)", "Price Range: On Sale,
  # 2 ranges")
  def price_range_label
    parts = []
    parts << 'On Sale' if @filter.on_sale?
    if @filter.custom_price?
      min, max = [@filter.min_price, @filter.max_price].map { |price| price && number_to_currency(price, precision: (price % 1).zero? ? 0 : 2) }
      parts << range_text(min, max)
    elsif @filter.on_sale? && @filter.selected_price_ranges.any?
      parts << pluralize(@filter.selected_price_ranges.size, 'range')
    end
    parts.any? ? "Price Range: #{parts.join(', ')}" : label('Price Range', @filter.selected_price_ranges)
  end

  # the stock button's label: the minimum in stock when there is one (ex: "Stock: At least 3"), else how many stock
  # options are checked
  def stock_label = @filter.custom_stock? ? "Stock: At least #{@filter.min_stock}" : label('Stock', @filter.selected_stock)

  # the quilt size button's label: the custom size when there is one (ex: "Size: W 50″ – 70″, L 60″ & up"), else how
  # many quilt sizes are checked
  def quilt_size_label
    return label('Size', @filter.selected_quilt_sizes) unless @filter.custom_quilt_size?
    sides = [['W', @filter.min_width, @filter.max_width], ['L', @filter.min_length, @filter.max_length]]
    parts = sides.filter_map do |side, min, max|
      "#{side} #{range_text(inches_text(min), inches_text(max))}" if min || max
    end
    "Size: #{parts.join(', ')}"
  end

  # a package's length in yards after its name (ex: " · 1422Y" for Large Spool, " · 100Y each" for prewound bobbins,
  # whose length is per bobbin), when it has one and its name doesn't already say it (ex: "150M / 164Y Spool")
  def package_length(package)
    return if package.length_yd.nil?
    length = "#{package.length_yd}Y"
    return if package.handle.include?(length)
    # the space before it is where the line breaks: the detail itself never wraps (see .product-filters__detail), so it
    # moves to the next line whole, where its dot is hidden (see the component's script)
    detail = safe_join([tag.span('· ', class: 'product-filters__dot'), "#{length}#{' each' if package.bobbin?}"])
    safe_join([' ', tag.span(detail, class: 'product-filters__detail')])
  end

  # the custom min / max price boxes, in the filter bar and the filter drawer (see ProductFilterBoxesComponent)
  def price_boxes
    rows = [{ name: 'price', aria: 'price', min: @filter.min_price, max: @filter.max_price }]
    render(ProductFilterBoxesComponent.new(kind: :price, rows:, prefix: '$', step: @price_step || 'any', divider: @price_ranges))
  end

  # the minimum in stock box, in the filter bar and the filter drawer (ex: at least 3), as the alternative to in / out of
  # stock
  def stock_boxes
    rows = [{ name: 'stock', label: 'At least', aria: 'quantity in stock', min: @filter.min_stock }]
    render(ProductFilterBoxesComponent.new(kind: :stock, rows:, step: 1, max: false, placeholder: 'Qty'))
  end

  # the custom quilt size's min / max boxes, a row for width and (when the filter has one) length
  def size_boxes
    rows = [{ name: 'width', label: 'Width', aria: 'width, in inches', min: @filter.min_width, max: @filter.max_width }]
    if @filter.quilt_lengths?
      rows << { name: 'length', label: 'Length', aria: 'length, in inches', min: @filter.min_length, max: @filter.max_length }
    end
    render(ProductFilterBoxesComponent.new(kind: :size, rows:, suffix: '″'))
  end

  # -----------------------------------------------------------------------------

  private

  # a number without a needless decimal (ex: 90 rather than 90.0)
  def number_box_value(number) = number && ((number % 1).zero? ? number.to_i : number)

  # a min / max as text (ex: "$50 – $90", "Up to $90", "$50 & up"); at least one is given
  def range_text(min, max)
    if min && max then "#{min} – #{max}"
    elsif max then "Up to #{max}"
    else "#{min} & up"
    end
  end

  # inches as text (ex: 60″, 81.5″; nil without any)
  def inches_text(inches) = inches && "#{number_box_value(inches)}″"

end
