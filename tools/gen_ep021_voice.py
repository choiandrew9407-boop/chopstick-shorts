import json, sys, time
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import tts_gemini as g
ROOT = Path(__file__).resolve().parent.parent
EP = ROOT / "episodes" / (sys.argv[1] if len(sys.argv) > 1 else "ep021")
VOICE = "Charon"
MODELS = ["gemini-3.8-flash-tts", "gemini-2.5-flash-preview-tts"]
model = MODELS[0]

def scene_texts(ep_dir):
    spec = json.loads((ep_dir / "script.json").read_text(encoding="utf-8"))
    texts = []
    hp = spec.get("hook_voice_parts") or [{"text": spec.get("hook_voice") or spec["hook_en"]}]
    texts.append(" ".join(p["text"].strip() for p in hp if p.get("text", "").strip()))
    for sc in spec["scenes"] + ([spec["cta"]] if spec.get("cta") else []):
        parts = sc.get("voice_parts") or [{"text": sc.get("voice") or ""}]
        texts.append(" ".join(p["text"].strip() for p in parts if p.get("text", "").strip()))
    return texts

out_dir = EP / "voice"; out_dir.mkdir(parents=True, exist_ok=True)
texts = scene_texts(EP)
first = True
for i, t in enumerate(texts):
    dst = out_dir / f"v{i}.wav"
    if dst.exists() and dst.stat().st_size > 1000:
        print(f"skip v{i}", flush=True); continue
    if not first: time.sleep(25)
    first = False
    while True:
        try:
            g.speak_to_wav(t, dst, voice=VOICE, model=model)
            break
        except RuntimeError as e:
            print(f"FAIL v{i} model={model}: {e}"[:300], flush=True)
            if model != MODELS[-1]:
                model = MODELS[-1]
                print(f"-> fallback model {model}", flush=True)
                continue
            raise
    print(f"OK v{i} ({model}) <- {t[:60]!r}", flush=True)
