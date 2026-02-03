lines = File.readlines("day1.input")

dial = 50
num_zeros = 0

lines.each do |line|
    direction = line[0]
    value = line[1..-1].to_i
    if direction == "L"
        dial = (dial - value) % 100
    else
        dial = (dial + value) % 100
    end
    if dial == 0
        num_zeros += 1
    end
end

puts "dial pointed at zero #{num_zeros} times"