class ProductFilterBoxesComponent < ViewComponent::Base

  # a filter's custom min / max boxes, under its options (see ProductFiltersComponent, which shows them in both the
  # filter bar and the filter drawer): "or", then a row of min / max boxes for each row (or just a min box, ex: stock)
  #
  # kind: :price, :size or :stock; the boxes are marked data-filter-custom-<kind> for ProductFiltersComponent's script
  # rows: one hash per row: name (the boxes' params are min_<name> / max_<name>), label (shown before the row's boxes;
  #   nil for none), aria (what the boxes are, after "Minimum" / "Maximum", ex: 'width, in inches'), min / max (the
  #   current limits; nil for none)
  # prefix / suffix: shown in each box before / after its number (ex: '$', '″')
  # step: how much the boxes' up / down arrows change the number ('any' for 1); any number can still be typed
  # divider: whether "or" goes above the boxes; false when the filter has no options for them to be an alternative to
  # max: whether each row has a max box; without one it's just the min box (ex: at least 3 in stock)
  # placeholder: the min box's placeholder (the max box's is always Max)
  def initialize(kind:, rows:, prefix: nil, suffix: nil, step: 'any', divider: true, max: true, placeholder: 'Min')
    @kind = kind
    @rows = rows
    @prefix = prefix
    @suffix = suffix
    @step = step
    @divider = divider
    @max = max
    @placeholder = placeholder
  end

  # -----------------------------------------------------------------------------

  # a box's value (ex: 90 rather than 90.0; blank without one)
  def box_value(number) = number && ((number % 1).zero? ? number.to_i : number)

  # the row's boxes: [bound, placeholder, word], the max only when the rows have one
  def bounds
    bounds = [['min', @placeholder, 'Minimum']]
    bounds << ['max', 'Max', 'Maximum'] if @max
    bounds
  end

end
