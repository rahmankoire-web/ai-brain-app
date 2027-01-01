import os
from huggingface_hub import snapshot_download

token = os.environ.get("HF_TOKEN")
if not token:
    raise SystemExit("HF_TOKEN is missing. Configure it as a Codespaces secret.")

snapshot_download(
    repo_id="RAHUM256/my-content-ai",
    local_dir="hf_model",
    token=token
)
print("Hugging Face download completed.")
