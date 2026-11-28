import os
import logging
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from google import genai
from dotenv import load_dotenv

load_dotenv()

app = FastAPI(title="LIFEOS AI Backend")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

class ChatRequest(BaseModel):
    message: str
    language: str = "Hindi"

@app.get("/")
def home():
    return {"status": "LIFEOS AI Backend is running"}

@app.post("/chat")
def chat(request: ChatRequest):
    api_key = os.getenv("GEMINI_API_KEY")

    if not api_key:
        raise HTTPException(
            status_code=500,
            detail="Gemini API key is not configured"
        )

    try:
        client = genai.Client(api_key=api_key)

        prompt = (
            f"You are LIFEOS AI, a helpful and honest assistant. "
            f"Reply in {request.language}. "
            f"User message: {request.message}"
        )

        response = client.models.generate_content(
            model="gemini-3.1-flash-lite",
            contents=prompt,
        )

        return {"reply": response.text}

    except Exception:
        logging.exception("GEMINI API ERROR")
        raise HTTPException(
            status_code=500,
            detail="AI service is temporarily unavailable"
        )