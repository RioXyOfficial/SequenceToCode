require_relative "enterprise"
require_relative "driver"
require_relative "vehicle"

class Main
  def self.main
    driver = Driver.new("driver@example.com")
    vehicle = Vehicle.new("CH001")
    enterprise = Enterprise.new([driver], [vehicle])

    enterprise.assignVehicleToDriver("CH001", "driver@example.com")

    puts "Vehicle assigned successfully"
  end
end

Main.main if __FILE__ == $PROGRAM_NAME