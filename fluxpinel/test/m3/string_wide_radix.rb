# A radix prefix can change the base of oct. Both methods must preserve
# all digits when the result outgrows a machine word.
["9" * 100, "-0x" + "f" * 33, "7" * 50, "0b" + "1" * 80,
 " +0D1_234_567_890_123_456_789_012", "09", "0xff", ""].each do |s|
  [:hex, :oct].each do |name|
    begin
      p s.public_send(name)
    rescue RangeError => e
      p e.class
    end
  end
end
p ("f" * 24).hex, ("7" * 24).oct
