class CreateAirQualityData < ActiveRecord::Migration[7.1]
  def change
    create_table :air_quality_data do |t|
      t.integer :record_id
      t.float :aqi
      t.float :pm10
      t.float :pm2_5
      t.float :no2
      t.float :so2
      t.float :o3
      t.float :temperature
      t.float :humidity
      t.float :wind_speed
      t.integer :respiratory_cases
      t.integer :cardiovascular_cases
      t.integer :hospital_admissions
      t.float :health_impact_score
      t.string :health_impact_class

      t.timestamps
    end
  end
end
