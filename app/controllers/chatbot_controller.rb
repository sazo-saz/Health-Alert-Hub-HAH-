class ChatbotController < ApplicationController
  before_action :authenticate_user!

  def index
    # Render the chatbot UI
  end

  def send_message
    user_message = params[:message].downcase
    username = current_user.email.split("@").first.capitalize # Personalized name

    # Rule-based responses with personalization
    bot_response = case user_message
                   when /hello|hi|hey/
                     "Hi #{username}! 👋 How can I help you with air quality and health impacts today?"
                   when /how are you?|how is it going?|sup|what's up/
                     "I'm doing well, #{username}! Let me know how I can assist you."
                   when /aqi|air quality index/
                     "AQI (Air Quality Index) is a number used to communicate the level of air pollution and associated health risks. Higher AQI means greater pollution and health concern."
                   when /pm10/
                     "PM10 (Particulate Matter ≤ 10 μm) includes particles that can irritate your lungs, eyes, and throat. Stay safe, #{username}!"
                   when /pm2\.5/
                     "PM2.5 are ultra-fine particles that can deeply penetrate your lungs and bloodstream, causing health issues."
                   when /no2/
                     "NO₂ (Nitrogen Dioxide) is a toxic gas from vehicles and industry. It worsens asthma and other respiratory conditions."
                   when /so2/
                     "SO₂ (Sulfur Dioxide) is linked to respiratory distress and acid rain. It mainly comes from burning fossil fuels."
                   when /o3|ozone/
                     "Ground-level ozone (O₃) contributes to smog and can trigger asthma, especially during summer days."
                   when /temperature/
                     "Temperature affects how pollutants disperse. Hot, stagnant air can trap pollution near the surface."
                   when /humidity/
                     "High humidity can worsen air pollution, mold, and allergen levels, especially for people with allergies."
                   when /wind speed/
                     "Wind helps clear pollutants. Low wind = more pollution buildup. High wind = better air circulation."
                   when /respiratory cases/
                     "Poor AQI is linked to asthma, bronchitis, and lung infections. Kids and seniors are most vulnerable."
                   when /cardiovascular cases/
                     "Air pollution raises the risk of heart attacks, strokes, and blood pressure issues. Stay aware, #{username}."
                   when /hospital admissions/
                     "Spikes in air pollution often lead to more hospital visits due to breathing and heart issues."
                   when /health impact score/
                     "The Health Impact Score quantifies how pollution harms public health using real-world data."
                   when /health impact class/
                     "Health Impact Class groups pollution effects into risk levels — like low, moderate, high, and very high."
                   when /thank you|thanks/
                     "You're welcome, #{username}! 🌱 Ask me anything else when you're ready."
                   else
                     {
                       response: "Sorry #{username}, I didn’t understand that. Try one of these topics:",
                       options: [
                         "AQI", "PM10", "PM2.5", "NO2", "SO2", "O3", 
                         "Temperature", "Humidity", "Wind Speed", 
                         "Respiratory Cases", "Cardiovascular Cases", 
                         "Hospital Admissions", "Health Impact Score", "Health Impact Class"
                       ]
                     }
                   end

    render json: bot_response.is_a?(Hash) ? bot_response : { response: bot_response }
  end
end
