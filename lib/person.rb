require 'pry'
class Person
  attr_reader :name, :happiness, :hygiene
  attr_accessor :bank_account

  def initialize(name, bank_account: 25, happiness: 8, hygiene: 8)
    @name = name
    @bank_account = bank_account
    @happiness = happiness
    @hygiene = hygiene
  end

  def happiness=(protect_happiness)
    @happiness = protect_happiness.clamp(0, 10)
  end

  def hygiene=(protect_hygiene)
    @hygiene = protect_hygiene.clamp(0,10)

  end
  
  def happy?
    @happiness > 7
  end

  def clean?
    @hygiene > 7
  end

  def get_paid(amount)
    @bank_account += amount
    "all about the benjamins"
  end

  def take_bath
    self.hygiene = hygiene + 4
    '♪ Rub-a-dub just relaxing in the tub ♫'
  end

  def work_out
    self.hygiene = hygiene - 3
    self.happiness = happiness + 2
    "♪ another one bites the dust ♫"
  end

  def call_friend(friend)
    self.happiness = self.happiness + 3
    friend.happiness = friend.happiness + 3
    "Hi #{friend.name}! It's #{self.name}. How are you?"
  end

  def start_conversation(friend, topic)
    case topic 
    when "politics" 
      self.happiness = self.happiness - 2
      friend.happiness = friend.happiness - 2
      "blah blah partisan blah lobbyist"

    when "weather"
      self.happiness = self.happiness + 1
      friend.happiness = friend.happiness + 1
      "blah blah sun blah rain"

    else 
      "blah blah blah blah blah"
    end
  end

end 

person = Person.new("Stella", bank_account: 100, happiness: 0)
puts person.name
puts person.bank_account
puts person.happiness

person2 = Person.new("Luna", happiness: 10, hygiene: 8)
puts person2.happiness
puts person2.hygiene






