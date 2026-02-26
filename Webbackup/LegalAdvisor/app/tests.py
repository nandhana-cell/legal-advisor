import google.generativeai as genai
print(genai.__version__)
print(hasattr(genai, "GenerativeModel"))
import google.generativeai as genai


# Configure with your API key
genai.configure(api_key="AIzaSyAduEHNgfrIKbihOtLOAUJf9NsoXsw7MW0")  # Replace with your actual key

for m in genai.list_models():
    print(m.name, "→", m.supported_generation_methods)

# Initialize the model (using the correct flash model)
model = genai.GenerativeModel('models/gemini-2.5-flash-lite')  # ✅ Current fastest model
# Generate response with chatbot personality
response = model.generate_content(
    f"""You are a friendly chat bot. Respond to the user's message with warmth and support.

    User: which law is used for suicide

    Provide a conversational response that:
    - Shows empathy and understanding
    - Uses bullet points when helpful for clarity
    - Keeps responses under 3 sentences unless more detail is needed
    - Maintains a supportive, professional tone""",
    generation_config={
        "temperature": 0.7,
        "max_output_tokens": 1000
    }
)
print("\nGemini:", response.text, "\n")
