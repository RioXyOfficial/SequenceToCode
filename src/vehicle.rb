class Vehicle
  attr_reader :chassisNumber

  def initialize(chassisNumber)
    @chassisNumber = chassisNumber
    @available = true
  end

  def isAvailable
    @available
  end

  def assign
    @available = false
  end
end