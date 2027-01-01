import os
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from huggingface_hub import HfApi, InferenceClient

app = FastAPI(title="AI Brain API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

TOKEN = os.getenv("HF_TOKEN")
REPO = "RAHUM256/my-content-ai"
MODEL = os.getenv("HF_MODEL")

client = InferenceClient(model=MODEL, token=TOKEN) if TOKEN and MODEL else None

class ChatRequest(BaseModel):
    message: str

@app.get("/")
def home():
    return {"app": "AI Brain", "huggingface": bool(TOKEN)}

@app.get("/health")
def health():
    return {"status": "ok", "huggingface_connected": bool(TOKEN)}

@app.get("/model-info")
def model_info():
    return {
        "repository": REPO,
        "model": MODEL or "Not configured",
        "token_configured": bool(TOKEN)
    }

@app.post("/chat")
def chat(req: ChatRequest):
    if not client:
        raise HTTPException(503, "Configure HF_TOKEN and HF_MODEL in backend environment.")
    try:
        response = client.chat_completion(
            messages=[{"role": "user", "content": req.message}],
            max_tokens=500
        )
        return {"response": response.choices[0].message.content}
    except Exception as e:
        raise HTTPException(502, f"Hugging Face inference failed: {str(e)}")
