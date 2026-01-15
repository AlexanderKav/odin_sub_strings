def sub_strings(string, dictionary)
  hash = {}
  string = string.downcase
  string = string.split

    string.each do |word|
      dictionary.each do |word2|
        if word.include?(word2)
          if hash.include?(word2)
              hash[word2] +=1
          elsif word.include?(word2)
            hash[word2] =1
          end
        end
      end
  end
  hash
end

string = "below"

dictionary = ["below","down","go","going",
"horn","how","howdy","it","i","low","own",
"part","partner","sit"]
string = "Howdy partner, sit down! How's it going?"
puts sub_strings(string, dictionary)