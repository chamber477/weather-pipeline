import requests


def extraer_lectura():
    latitude = 40.4168
    longitude = -3.7038

    url = "https://api.open-meteo.com/v1/forecast"
    params = {
        "latitude": latitude,
        "longitude": longitude,
        "current": "temperature_2m,relative_humidity_2m",
    }

    response = requests.get(url, params=params, timeout=10)
    response.raise_for_status()
    data = response.json()

    hora = data["current"]["time"]
    temperatura = data["current"]["temperature_2m"]
    humedad = data["current"]["relative_humidity_2m"]

    lectura = ("Madrid", hora + "+00:00", temperatura, humedad)
    return lectura


if __name__ == "__main__":
    print(extraer_lectura())