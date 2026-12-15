require_relative "person"
require_relative "vehicle"
require_relative "exceptions"

class Driver < Person
  attr_reader :vehicles

  def initialize(emailAddress)
    super(emailAddress)
    @vehicles = []
  end

  def takeVehicle(vehicle)
    unless vehicle.isAvailable
      raise VehicleAlreadyAssignedException, vehicle.chassisNumber
    end

    vehicle.assign
    @vehicles << vehicle
    nil
  end
end