import os
from openai import OpenAI

# Set OPENAI_API_KEY in your environment before running this script.
if not os.environ.get("OPENAI_API_KEY"):
    raise SystemExit("OPENAI_API_KEY is not set. Export it and re-run.")

client = OpenAI()  # SDK reads OPENAI_API_KEY from the environment

# Get list of models
for model in client.models.list():
    print(model.id)

