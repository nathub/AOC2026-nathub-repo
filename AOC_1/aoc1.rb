#!/usr/bin/env ruby
#ruby version 4.0.6 using rbenv


if __FILE__ == $0
	begin
		input = File.new('input1.txt')
		myList = {}
		categoryA = nil
		countA = 0
		categoryB = nil
		countB = 0
		categoryC = nil
		countC = 0

		while (id = input.readline)

			if (id.respond_to?(:to_i)) then 
				#Confirming we read an integer
				id = id.to_i
	
				#Adding to hash
				if (myList[id]) then 
					myList[id] = myList[id] + 1
				else 
					myList[id] = 1
				end
			#Else it wasn't a number, we just skip	
			else
				puts "ID Not A Number! Skipping!"
				puts "\n"
			end
		end
	rescue EOFError
		#puts "myList: #{myList}"

		bigList = myList.sort_by{|key, val| -val}

		categoryA = bigList[0][0]
		countA = bigList[0][1]
		categoryB = bigList[1][0]
		countB = bigList[1][1]
		categoryC = bigList[2][0]
		countC = bigList[2][1]
		
		puts "CategoryA: #{categoryA} count: #{countA}."
		puts "CategoryB: #{categoryB} count: #{countB}."
		puts "CategoryC: #{categoryC} count: #{countC}." 

		puts categoryA * categoryB * categoryC
		#puts myList
		#puts bigList
	end#end rescue and begin
end#end If __FILE__

