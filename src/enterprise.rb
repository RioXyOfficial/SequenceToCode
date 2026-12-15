require_relative "driver"
require_relative "vehicle"
require_relative "exceptions"

class Enterprise
  def initialize(drivers, vehicles)
    @drivers = drivers
    @vehicles = vehicles
  end

  def assignVehicleToDriver(chassisNumber, driverEmailAddress)
    driver = getDriverByEmailAddress(driverEmailAddress)
    vehicle = getVehicleByChassisNumber(chassisNumber)

    driver.takeVehicle(vehicle)
  end

  private

  def getDriverByEmailAddress(driverEmailAddress)
    @drivers.each do |driver|
      return driver if driver.emailAddress == driverEmailAddress
    end

    raise DriverNotFoundException, driverEmailAddress
  end

  def getVehicleByChassisNumber(chassisNumber)
    @vehicles.each do |vehicle|
      return vehicle if vehicle.chassisNumber == chassisNumber
    end

    raise VehicleNotFoundException, chassisNumber
  end
end