; One event per region, reinterpreted by climate. Order matches the weather
; enum. Moving between climates does not reset the event or its duration.
WeatherClimatePointers:
	dw WeatherClimateTemperate, WeatherClimateTropical
	dw WeatherClimateCold, WeatherClimateArid
ASSERT @ - WeatherClimatePointers == NUM_WEATHER_CLIMATES * 2

WeatherClimateTemperate:
	db WEATHER_CLEAR, WEATHER_OVERCAST, WEATHER_LIGHT_RAIN
	db WEATHER_HEAVY_RAIN, WEATHER_THUNDERSTORM, WEATHER_FOG
	db WEATHER_SNOW, WEATHER_HEAVY_SNOW, WEATHER_SANDSTORM
	db WEATHER_HEATWAVE, WEATHER_WIND
ASSERT @ - WeatherClimateTemperate == NUM_WEATHER_TYPES

; Ryuka already has its own wetter day/night event weights.
WeatherClimateTropical:
	db WEATHER_CLEAR, WEATHER_OVERCAST, WEATHER_LIGHT_RAIN
	db WEATHER_HEAVY_RAIN, WEATHER_THUNDERSTORM, WEATHER_FOG
	db WEATHER_LIGHT_RAIN, WEATHER_HEAVY_RAIN, WEATHER_OVERCAST
	db WEATHER_HEATWAVE, WEATHER_WIND
ASSERT @ - WeatherClimateTropical == NUM_WEATHER_TYPES

WeatherClimateCold:
	db WEATHER_CLEAR, WEATHER_OVERCAST, WEATHER_SNOW
	db WEATHER_HEAVY_SNOW, WEATHER_HEAVY_SNOW, WEATHER_FOG
	db WEATHER_SNOW, WEATHER_HEAVY_SNOW, WEATHER_OVERCAST
	db WEATHER_CLEAR, WEATHER_WIND
ASSERT @ - WeatherClimateCold == NUM_WEATHER_TYPES

; Dry air: weak rain fronts dissipate; stronger fronts kick up dust.
WeatherClimateArid:
	db WEATHER_CLEAR, WEATHER_OVERCAST, WEATHER_CLEAR
	db WEATHER_SANDSTORM, WEATHER_SANDSTORM, WEATHER_SANDSTORM
	db WEATHER_CLEAR, WEATHER_SANDSTORM, WEATHER_SANDSTORM
	db WEATHER_HEATWAVE, WEATHER_SANDSTORM
ASSERT @ - WeatherClimateArid == NUM_WEATHER_TYPES

; Records: map group, map ID, climate. Use GROUP_<map> rather than numeric
; IDs so similarly numbered maps in another region remain independent.
WeatherClimateOverrides:
	db GROUP_NORTH_CITY, NORTH_CITY, WEATHER_CLIMATE_COLD
	; Connected northern route uses the same outdoor tileset.
	db GROUP_ROUTE_26, ROUTE_26, WEATHER_CLIMATE_COLD
	db GROUP_BLUE_FOREST, BLUE_FOREST, WEATHER_CLIMATE_COLD
	db GROUP_MT_FUJI, MT_FUJI, WEATHER_CLIMATE_COLD
	; Add desert and Ryuka overrides here once their map IDs are defined.
	db $ff
