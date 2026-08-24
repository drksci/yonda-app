# Pluggable Audio & Audio-Loom Engine

The audio engine automatically chooses the optimal voice pipeline based on current network bandwidth and content sensitivity:

| Content Tier | Optimal Engine | Fallback Engine (Offline) |
|---|---|---|
| **Sacred / Indigenous Lore** | ElevenLabs Custom Voice Model | High-Quality On-Device TTS |
| **Historical & Folklore** | ElevenLabs Standard / Streaming | On-Device TTS (`flutter_tts`) |
| **Commercial / Bakery / Pubs** | Device Native TTS | On-Device TTS |

## Audio Production Scripting

The AI output includes:
1. **Primary Spoken Vocal Track**
2. **Ambience Track**: Background loop at 15% volume (`rain_on_windshield`, `1920s_jazz`, `eerie_wind_loop`)
3. **Sound FX Markers**: Precise timestamp events triggering ambient audio effects.
