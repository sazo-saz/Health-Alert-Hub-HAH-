let city = {
  aqi: 150,
  money: 1000,
  happiness: 70,
  greenCover: 20,
  traffic: 60
};

function applyAction(action) {
  switch (action) {
    case "build_park":
      //city.money -= 100;
      city.greenCover += 5;
      city.aqi -= 10;
      city.happiness += 3;
      break;
    case "ban_diesel":
      //city.money -= 150;
      city.traffic -= 10;
      city.aqi -= 15;
      city.happiness -= 2;
      break;
    case "run_awareness":
      //city.money -= 50;
      city.happiness += 5;
      city.aqi -= 5;
      break;

    // 🆕 NEW NEGATIVE ACTIONS
    case "build_factory":
      //city.money += 200;
      city.greenCover -= 5;
      city.aqi += 20;
      break;
    case "burn_waste":
      city.aqi += 30;
      city.happiness -= 10;
      break;
    case "cut_trees":
      city.greenCover -= 10;
      city.aqi += 15;
      break;
    case "fuel_subsidy":
      city.traffic += 15;
      city.aqi += 10;
      break;
  }
  updateStatus();
}


function nextDay() {
  const pollution = city.traffic * 0.3 + (100 - city.greenCover) * 0.2;
  const variation = Math.floor(Math.random() * 20);
  city.aqi = Math.min(Math.max(50, city.aqi + pollution - variation), 500);
  updateStatus();
}

function getAQIGrade(aqi) {
  if (aqi < 75) return "A+ (Excellent!) 🌟";
  if (aqi < 125) return "B (Good)";
  if (aqi < 200) return "C (Moderate)";
  if (aqi < 300) return "D (Poor)";
  return "F (Very Bad!) ☠️";
}

function updateStatus() {
  document.getElementById("game-status").innerText =
    `🌫️ AQI: ${city.aqi}\n` +
    `😄 Happiness: ${city.happiness}\n` +
    `🌳 Green Cover: ${city.greenCover}%\n` +
    `🚦 Traffic: ${city.traffic}`;

  // Final grade
  const grade = getAQIGrade(city.aqi);
  document.getElementById("score").innerText = `Final Score: ${grade}`;

  // Show warning if AQI is high
  const popup = document.getElementById("warning-popup");
  if (city.aqi > 300) {
    popup.classList.remove("hidden");
  } else {
    popup.classList.add("hidden");
  }

  // Visual AQI Bar Color Logic
  const aqiBar = document.getElementById("aqi-fill");
  aqiBar.style.width = Math.min(city.aqi / 5, 100) + "%";

  let color = "#66cc66"; // Good
  if (city.aqi > 300) color = "#cc0000";
  else if (city.aqi > 200) color = "#ff6600";
  else if (city.aqi > 125) color = "#ffcc00";

  aqiBar.style.backgroundColor = color;
}


window.onload = updateStatus;
