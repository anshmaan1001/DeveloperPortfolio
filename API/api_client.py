import json
from urllib.request import urlopen
from urllib.error import URLError, HTTPError

API_URL = "https://jsonplaceholder.typicode.com/posts/1"
OUTPUT_FILE = "API/api_response.json"

def main():
    try:
        with urlopen(API_URL, timeout=15) as response:
            data = json.loads(response.read().decode("utf-8"))
        with open(OUTPUT_FILE, "w", encoding="utf-8") as file:
            json.dump(data, file, indent=4)
        print("API request successful.")
        print("Title:", data.get("title", "No title found"))
        print("Saved response to:", OUTPUT_FILE)
    except (HTTPError, URLError, TimeoutError) as error:
        print("Could not retrieve API data:", error)
    except OSError as error:
        print("File error:", error)

if __name__ == "__main__":
    main()
