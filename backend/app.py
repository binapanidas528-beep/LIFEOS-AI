import os
import logging
import json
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
class SmartCoachRequest(BaseModel):
    goal: str
    mission_title: str
    mission_description: str
    difficulty_reason: str
    language: str = "Hindi"
    completed_missions: list[str] | None = None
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
@app.post("/magic/plan")
def magic_plan(request: MagicPlanRequest):
    api_key = os.getenv("GEMINI_API_KEY")

    if not api_key:
        raise HTTPException(
            status_code=500,
            detail="Gemini API key is not configured"
        )

    if not request.goal.strip():
        raise HTTPException(
            status_code=400,
            detail="Please enter your goal"
        )

    try:
        client = genai.Client(api_key=api_key)

        conversation_text = json.dumps(
            request.conversation or [],
            ensure_ascii=False
        )

        prompt = f"""
You are LIFEOS Magic Mode, a helpful and practical personal AI coach.

Reply in {request.language}.

User's main goal:
{request.goal}

Previous conversation:
{conversation_text}

Your job:
1. Understand the user's goal.
2. If important information is missing, ask 1 to 3 clear questions.
3. If enough information is available, create a realistic step-by-step plan.
4. Break the plan into daily missions.
5. Never promise guaranteed success, money, or results.
6. Keep missions practical and achievable.

Return ONLY valid JSON with this exact structure:

{{
  "reply": "A friendly response or plan summary",
  "needs_clarification": true,
  "questions": ["Question 1"],
  "missions": [
    {{
      "day": 1,
      "title": "Mission title",
      "description": "What the user should do"
    }}
  ]
}}

If clarification is needed, set needs_clarification to true and missions to an empty array.
If the plan is ready, set needs_clarification to false and provide missions.
"""

        response = client.models.generate_content(
            model="gemini-3.1-flash-lite",
            contents=prompt,
        )

        raw_text = response.text or ""
        cleaned_text = raw_text.strip()

        if cleaned_text.startswith("```"):
            cleaned_text = cleaned_text.split("\n", 1)[-1]
            if cleaned_text.endswith("```"):
                cleaned_text = cleaned_text[:-3].strip()

        result = json.loads(cleaned_text)

        if not isinstance(result, dict):
            raise ValueError("Invalid Magic Mode response")

        return result

    except Exception:
        logging.exception("MAGIC MODE API ERROR")
        raise HTTPException(
            status_code=500,
                        detail="Magic Mode is temporarily unavailable"
        )

@app.post("/magic/coach")
def magic_coach(request: SmartCoachRequest):
    api_key = os.getenv("GEMINI_API_KEY")

    if not api_key:
        raise HTTPException(
            status_code=500,
            detail="Gemini API key is not configured"
        )

    if not request.goal.strip() or not request.mission_title.strip():
        raise HTTPException(
            status_code=400,
            detail="Goal and mission title are required"
        )

    try:
        client = genai.Client(api_key=api_key)

        completed_text = json.dumps(
            request.completed_missions or [],
            ensure_ascii=False
        )

        prompt = f"""
You are LIFEOS Smart Coach, a kind and practical AI coach.
Reply in {request.language}.

User's main goal:
{request.goal}

Mission that the user could not complete:
{request.mission_title}

Original mission description:
{request.mission_description}

Reason for difficulty:
{request.difficulty_reason}

Missions already completed:
{completed_text}

Your tasks:
1. Never blame or discourage the user.
2. Understand the difficulty.
3. Suggest one simpler and achievable replacement mission.
4. Keep the user's original goal in mind.
5. Never remove or change completed missions.
6. If the reason is unclear, ask one short question.

Return ONLY valid JSON in this format:
{{
  "reply": "A supportive message",
  "needs_clarification": false,
  "new_mission": {{
    "title": "Simpler mission title",
    "description": "Clear steps for the new mission"
  }}
}}

If clarification is needed, set needs_clarification to true
and new_mission to null.
"""

        response = client.models.generate_content(
            model="gemini-3.1-flash-lite",
            contents=prompt,
        )

        cleaned_text = (response.text or "").strip()

        if cleaned_text.startswith("```"):
            cleaned_text = cleaned_text.split("\n", 1)[-1]
            if cleaned_text.endswith("```"):
                cleaned_text = cleaned_text[:-3].strip()

        result = json.loads(cleaned_text)

        if not isinstance(result, dict):
            raise ValueError("Invalid Smart Coach response")

        return result

    except Exception:
        logging.exception("SMART COACH API ERROR")
        raise HTTPException(
            status_code=500,
            detail="Smart Coach is temporarily unavailable"
        )
