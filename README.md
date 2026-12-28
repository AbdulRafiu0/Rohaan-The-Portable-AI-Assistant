# Rohaan-The-Portable-AI-


Rohaan — The Portable AI Assistant (Sovereign NVMe AI)

A zero-dependency, offline-capable, portable AI assistant engineered in 100% pure Rust (std only) designed to live on an NVMe drive and run across Windows and Linux systems without installation.

✨ Key Features

• Zero External Dependencies: Built purely with Rust's standard library (std)—no external crates, Python runtime dependencies, or background servers (like Ollama) required at runtime.
• Plug-and-Play Portability: Automatically detects its NVMe root directory via THIS_IS_MY_AI_NVME.txt and adapts to any Windows or Linux host machine.
• Custom Quantized Inference Engine: Native int8 matrix multiplication, RMSNorm, RoPE, Grouped-Query Attention (GQA), SwiGLU, and KV-cache running directly from a custom binary format (model.bin).
• 3-Tier Permission & Security Sandbox:
	• SAFE (Default): Read-only access (with strict canonical path blocks on .ssh, .env, passwords, cookies, wallets) and writes restricted to workspace/, data/, knowledge/, and logs/.
	• TASK: Single-action elevated permission with dry-run previews.
	• GOD: SHA-256 password-authenticated full access with automatic file backups (backup/) and a 10-minute auto-expiry timer.
	• Instant Kill Switch: Type "Sleep Mode", "Code Red", or hit the UI button to immediately lock back to SAFE mode.
• Persistent Atomic Memory: Crash-safe .dat storage (write .tmp -> sync_all() -> rename()) with built-in BM25/TF-IDF retrieval over knowledge/*.txt.
• Dark Jarvis HUD Interface: Built-in multithreaded HTTP server (127.0.0.1:8420) with English & Roman Urdu support, real-time system health/fingerprint telemetry, and mode countdowns.

🧠 Setup: Adding Your Model to the brain/ Folder

Because model.bin files are large (typically 1.5 GB – 3 GB), the model weights are not included in this repository. Before launching the AI, generate or convert a model into my_ai/brain/.

Option A: Convert a Real Model (Qwen2.5-3B or Llama-3.2-3B) — Recommended

Use the included Python converter (my_ai/src/tools_py/convert_weights.py) to quantize a HuggingFace model into model.bin (custom JARV binary format) and vocab.txt.
1. Install conversion dependencies (only needed once on your setup machine):bash
pip install torch transformers numpy safetensors
Use code with caution.
2. Run the weight converter from the root directory:bash
python my_ai/src/tools_py/convert_weights.py --model Qwen/Qwen2.5-3B-Instruct --out my_ai/brain
Use code with caution.
(If you already downloaded the HuggingFace model folder locally, pass its path to --model, e.g., --model path/to/Qwen2.5-3B-Instruct.)
3. Verify the output: Ensure both files exist inside my_ai/brain/:Show Code
Download diagram SVG

Option B: Generate a Lightweight Dummy Model (For Testing)

If you want to test the UI, memory system, and tool execution immediately without downloading a multi-gigabyte model, run the converter in --dummy mode (uses pure Python std, zero packages required):
bash
python my_ai/src/tools_py/convert_weights.py --dummy
Use code with caution.
This creates a ~200 KB test model.bin and vocab.txt inside my_ai/brain/.

🚀 How to Run


Windows

Double-click START_AI.bat in the root folder, or run it from PowerShell/Command Prompt:
powershell
.\START_AI.bat
Use code with caution.

Linux

Make the launcher executable (first time only) and run START_AI.sh:
bash
chmod +x START_AI.sh
./START_AI.sh
Use code with caution.
Once started, the AI will run its boot diagnostics, print "Hello Sir, Welcome Back", and automatically open the Jarvis HUD in your browser at:
text
http://127.0.0.1:8420
Use code with caution.

🛠️ Building from Source (Optional)

Pre-compiled binaries (my_ai_win.exe and my_ai_linux) are located in my_ai/bin/. If you modify any .rs files in my_ai/src/, recompile with Cargo:
bash
cd my_ai
cargo build --release
Use code with caution.
Copy the compiled binary from my_ai/target/release/ into my_ai/bin/ (my_ai_win.exe on Windows or my_ai_linux on Linux).

📁 Directory Overview