module HawthorneCore::Helpers::PhoneNumber

  # -----------------------------------------------------------------------------

  # format a US phone number
  # ex: given '18458024726', return '1 (845) 802-4726'
  def self.us_format(phone_number:)
    digits = phone_number.to_s.gsub(/\D/, '')
    return phone_number if digits.length != 11 || digits[0] != '1'
    "#{digits[0]} (#{digits[1,3]}) #{digits[4,3]}-#{digits[7,4]}"
  end

  # -----------------------------------------------------------------------------

end
