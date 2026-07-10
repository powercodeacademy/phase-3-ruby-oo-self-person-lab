require "pry"

class Person
attr_reader :name
attr_accessor :bank_account
attr_accessor :happiness, :hygiene


  def initialize(name)
    @name = name
    @bank_account = 25
    @happiness = 8
    @hygiene = 8
  end

  def happiness=(value)
    @happiness = value.clamp(0, 10)
  end

  def hygiene=(value)
    @hygiene = value.clamp(0, 10)
  end

  def happy?
    happiness > 7
  end

  def clean?
    hygiene > 7
  end
  
  def get_paid(dollas)
    self.bank_account = bank_account + dollas
    return "all about the benjamins"
  end

  def take_bath
    self.hygiene = hygiene + 4
    return "♪ Rub-a-dub just relaxing in the tub ♫"
  end

  def work_out
    self.hygiene = hygiene - 3
    self.happiness = happiness + 2
    "♪ another one bites the dust ♫"
  end

  def call_friend(friend)
    self.happiness = happiness + 3
    friend.happiness = friend.happiness + 3
    return "Hi #{friend.name}! It's #{name}. How are you?"
  end

  def start_conversation(friend, topic)
    if topic == "politics"
      self.happiness = happiness - 2
      friend.happiness = friend.happiness - 2
      return "blah blah partisan blah lobbyist"
    elsif topic == "weather"
      self.happiness = happiness + 1
      friend.happiness = friend.happiness + 1
      return "blah blah sun blah rain"
    else
      "blah blah blah blah blah"
    end
  end
end
