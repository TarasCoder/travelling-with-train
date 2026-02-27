entering_right_stations = true
stations = ["Greenwood", "Riverside", "Oldtown", "Central", "Highrise", "Airport", "Seaside", "Farmland"]
    print "Where you are? "
    user_location = gets.chomp
    if stations.include?(user_location)
        user_location_index = stations.index(user_location)
        puts user_location_index
    end
    until stations.include?(user_location)
        print "I don't know this place. Please double check where you are? "
        user_location = gets.chomp
        user_location_index = stations.index(user_location)
    end
while entering_right_stations do
    print "Where you want to go? "
    user_destination = gets.chomp
    user_destination_index = stations.index(user_destination)
    puts user_destination_index

    if stations.include?(user_destination)
        while user_location_index != user_destination_index
            puts ">train stops: #{stations[user_location_index]}"
            puts "train moves..."
            user_location_index = (user_location_index + 1) % stations.length
        end
        puts ">train stops: #{stations[user_location_index]}"
    else 
        entering_right_stations = false
    end
end

puts "Unfortunately our rails are not there yet. Thank you for taking our services."
