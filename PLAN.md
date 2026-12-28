# PLAN.md — Sovereign NVMe AI (Jarvis) Master Blueprint & Execution Tracker

## 🤖 AGENT OPERATING PROTOCOL (READ FIRST — ZERO TOKEN WASTE)
1. **Stateful Resume:** Do NOT ask the user what to do. Immediately read this `PLAN.md` and inspect the directory tree to find the first unchecked `[ ]` task.
2. **Half-Written File Recovery:** Before starting the next `[ ]` item, inspect the most recently modified file(s) from the previous `[x]` item. If a file is incomplete, truncated, or fails `cargo check` / syntax validation, finish and fix it first.
3. **Zero Token Waste:**
   - Do NOT read or output files unrelated to the current `[ ]` task.
   - Do NOT write long explanations, tutorials, or summaries. Output only brief status lines (`[DONE] Task X.Y — verified`).
   - Complete **1 to 2 atomic tasks per turn**, verify compilation/syntax, mark `[x]` in `PLAN.md`, and stop cleanly.
4. **Hard Architectural Constraints (NEVER VIOLATE):**
   - **Rust `std` ONLY:** Zero external crates in `Cargo.toml` (`[dependencies]` must remain empty). No `serde`, no `tokio`, no `reqwest`, no `ollama`, no `langchain`.
   - **No JSON/NPZ in Rust:** Use custom binary `model.bin`, line-indexed `vocab.txt`, and pipe-delimited `.dat` files (`KEY|TIMESTAMP|VALUE`).
   - **Atomic Writes:** All `.dat` saves must write to `.tmp` -> `sync_all()` -> `rename()`.
   - **One-Way Internet:** Use OS `curl` via `std::process::Command` for GET/search/download only. Strip local paths/usernames from queries. Zero POST/upload functions exist anywhere in the codebase.
   - **Security:** Store God Mode password as SHA-256 hash only. Always `std::fs::canonicalize()` paths before checking the read blocklist (`.ssh`, `.env`, `passwords`, `cookies`, `wallets`).

---

## 📁 TARGET DIRECTORY STRUCTURE
```text
/nvme_root/
├── PLAN.md
├── THIS_IS_MY_AI_NVME.txt
├── START_AI.bat
├── START_AI.sh
└── my_ai/
    ├── Cargo.toml                  # ZERO external dependencies
    ├── bin/
    │   ├── my_ai_win.exe
    │   └── my_ai_linux
    ├── brain/
    │   ├── model.bin               # Custom binary header + quantized int8 weights
    │   └── vocab.txt               # 1 token per line (line index = token ID)
    ├── src/
    │   ├── main.rs                 # Entry point, boot sequence, REPL/server loop
    │   ├── config.rs               # NVMe root discovery, constants, SHA-256 hash
    │   ├── memory.rs               # Atomic .dat storage, BM25 /knowledge/ search
    │   ├── system_detect.rs        # Host fingerprint (OS, CPU, RAM, Hostname)
    │   ├── health.rs               # Drive space, file integrity, backup status
    │   ├── permission.rs           # SAFE / TASK / GOD (10-min timer) + canonical blocklist
    │   ├── tools.rs                # File read, NVMe-sandboxed write, Dry Run, backup
    │   ├── internet.rs             # Query sanitizer + OS curl GET wrapper
    │   ├── tokenizer.rs            # Pure Rust std BPE encoder/decoder
    │   ├── model.rs                # Pure Rust std Transformer (RMSNorm, RoPE, GQA, SwiGLU, KV-cache)
    │   ├── ui.rs                   # Pure Rust std TcpListener HTTP server on 127.0.0.1
    │   └── tools_py/
    │       ├── convert_weights.py  # HuggingFace -> model.bin + vocab.txt converter (with --dummy mode)
    │       └── lora_train.py       # Sunday offline LoRA fine-tuner (Python + NumPy/PyTorch)
    ├── ui/
    │   ├── index.html              # Dark Jarvis chat interface
    │   ├── style.css               # Minimalist dark HUD styling
    │   └── app.js                  # Fetch API chat loop, mode indicators, kill-switch trigger
    ├── data/
    │   ├── memory.dat
    │   ├── last_session.dat
    │   └── systems.dat
    ├── knowledge/                  # Learned facts & web summaries (.txt)
    ├── workspace/                  # Default AI write-only directory
    ├── backup/                     # Auto-backups before God Mode modifications
    └── logs/
        ├── audit.log
        └── chat_history.log
```

---

## ✅ EXECUTION CHECKLIST

### PHASE 1 — Scaffolding & Launchers
- [x] **1.1** Create full directory structure (`my_ai/bin`, `brain`, `src/tools_py`, `ui`, `data`, `knowledge`, `workspace`, `backup`, `logs`), marker file `THIS_IS_MY_AI_NVME.txt`, empty `Cargo.toml` (`edition = "2021"`, zero dependencies), and empty placeholder files.
- [x] **1.2** Write `START_AI.bat` (Windows: locates drive via `THIS_IS_MY_AI_NVME.txt`, launches `my_ai\bin\my_ai_win.exe`) and `START_AI.sh` (Linux: `chmod +x`, locates mount point, launches `./my_ai/bin/my_ai_linux`).
- [x] **1.3** Implement `src/config.rs`: locate NVMe root path by walking up from executable for `THIS_IS_MY_AI_NVME.txt`, define canonical paths, and implement pure Rust `std` SHA-256 hashing (~60 lines) for the God Mode password. Verify with `cargo check`.

### PHASE 2 — Core Guardrails, Memory & System Awareness
- [x] **2.1** Implement `src/memory.rs`: atomic write helper (`write .tmp` -> `sync_all()` -> `rename()`), read/write for `memory.dat`, `last_session.dat`, and `systems.dat`, plus a simple keyword/TF-IDF retriever over `my_ai/knowledge/*.txt`. Verify with `cargo check`.
- [x] **2.2** Implement `src/system_detect.rs` and `src/health.rs`: extract Hostname, OS, CPU core count (`std::thread::available_parallelism`), and RAM (via OS files/commands); compare fingerprint against `last_session.dat` (`Same System` vs `New System Detected`); check `model.bin` + `memory.dat` integrity and free disk space. Verify with `cargo check`.
- [x] **2.3** Implement `src/permission.rs`: state machine for `SAFE` (default), `TASK` (single-action prompt), and `GOD` (verifies SHA-256 password + `"God Mode ON"`, `std::time::Instant` 10-minute auto-expiry); canonical path resolver (`std::fs::canonicalize`) blocking `.ssh`, `.env`, `passwords`, `cookies`, `wallets` on reads, and blocking writes outside `/workspace/`, `/data/`, `/knowledge/`, `/logs/` unless in `TASK`/`GOD` mode; instant Kill Switch (`"Sleep Mode"` / `"Code Red"` -> locks to `SAFE`). Verify with `cargo check`.

### PHASE 3 — Safe Tools & One-Way Internet
- [x] **3.1** Implement `src/tools.rs`: full-PC file reader (respecting blocklist), NVMe workspace writer, Dry-Run diff preview generator, automatic pre-modify file copier to `my_ai/backup/`, and append-only logger to `logs/audit.log`. Verify with `cargo check`.
- [x] **3.2** Implement `src/internet.rs`: strict outbound query sanitizer (strips file paths, drive letters, usernames, and private tokens) + `std::process::Command` wrapper calling `curl -sL --max-time 10` for HTML/text fetch and DuckDuckGo lite search parsing (HTML tag stripper in pure `std`). Verify with `cargo check`.

### PHASE 4 — Python Weight Converter & Pure Rust `std` Inference Engine
- [x] **4.1** Define `model.bin` binary spec (36-byte header: Magic `b"JARV"`, `u32` version=1, `vocab_size`, `dim`, `hidden_dim`, `n_layers`, `n_heads`, `n_kv_heads`, `max_seq_len`, followed by `f32` RMSNorm weights and `f32` scale + `int8` quantized matrices) and write `src/tools_py/convert_weights.py` supporting both real Qwen2.5-3B / Llama-3.2-3B export AND a `--dummy` flag (pure Python `struct` + `random`, zero external packages) that generates a ~200 KB test `model.bin` + `vocab.txt` into `my_ai/brain/`. Run `python my_ai/src/tools_py/convert_weights.py --dummy` to verify.
- [x] **4.2** Implement `src/tokenizer.rs`: load `vocab.txt`, implement UTF-8 byte-level BPE encoding and decoding in pure Rust `std`, plus chat-template token formatting (`<|im_start|>system`, `user`, `assistant`). Verify with `cargo check`.
- [x] **4.3** Implement `src/model.rs` (Part 1 — Math & Loader): memory-safe binary loader for `model.bin`, dequantizing `int8` matmul (`dot_q8`), RMSNorm, RoPE (Rotary Position Embeddings), SiLU/SwiGLU, and Softmax in pure Rust `std`. Verify with `cargo check`.
- [x] **4.4** Implement `src/model.rs` (Part 2 — Attention, KV-Cache & Sampler): Grouped-Query Attention (GQA) with pre-allocated KV-cache, multi-threaded matmul rows using `std::thread::scope`, temperature/top-p sampler, and `[TOOL:...]` tag parser. Verify with `cargo check`.

### PHASE 5 — Localhost Dark Jarvis UI & Main Loop
- [x] **5.1** Implement `src/ui.rs`: lightweight multi-threaded HTTP/1.1 server on `127.0.0.1:8420` using `std::net::TcpListener` serving static files from `my_ai/ui/` and JSON-free POST `/api/chat` & `/api/status` endpoints (simple delimited payload), plus auto-opening the default browser on startup. Verify with `cargo check`.
- [x] **5.2** Build `my_ai/ui/index.html`, `style.css`, and `app.js`: dark Jarvis HUD theme, top status bar (System Fingerprint, Health %, Mode badge `SAFE`/`TASK`/`GOD`, Countdown timer), center scrollable chat stream (English + Roman Urdu UTF-8 support), bottom input box, and red `CODE RED` emergency lock button.
- [x] **5.3** Wire everything together in `src/main.rs`: boot checks -> system fingerprint -> `"Hello Sir, Welcome Back"` greeting -> background 30-second atomic auto-save thread -> chat inference loop -> tool execution -> graceful shutdown on unplug/exit. Verify `cargo build --release` against the dummy `model.bin`.

### PHASE 6 — Sunday Backup & Offline Training Script
- [x] **6.1** Add Sunday auto-backup check in `src/health.rs` / `src/main.rs` (detects if current day is Sunday and last backup > 6 days ago, copies `model.bin`, `memory.dat`, and `knowledge/` to configured secondary NVMe path if mounted).
- [x] **6.2** Write `src/tools_py/lora_train.py`: offline script to fine-tune LoRA adapters on `logs/chat_history.log` + `knowledge/` (English + Roman Urdu + `[TOOL:...]` formatting) and re-export updated `model.bin`.
- [x] **6.3** Final end-to-end verification: compile release binaries for Windows (`my_ai_win.exe`) and Linux (`my_ai_linux`), run a simulated test prompt using the dummy `model.bin`, and verify `audit.log` and atomic `.dat` persistence.
