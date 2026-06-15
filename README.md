# OS-Level Sequential Clipboard Buffer

A lightweight, production-ready Windows automation utility engineered using **AutoHotkey (AHK)**. It intercepts the native OS clipboard ecosystem, building a fast in-memory data queue (`FIFO structural buffer`) designed to orchestrate high-throughput, sequential macro text injections into active dynamic forms.

## Features & Hotkeys Map

| Trigger | Action | Technical Protocol |
| :--- | :--- | :--- |
| **`Ctrl + U`** | **Capture Data** | Emulates native copy (`^c`), validates string metrics, and pushes content into the sequence buffer list. |
| **`Shift + .`** | **Sequential Paste** | Automates workspace selection (`^a`), injects the active queue item, and fires optional cascading post-processing clicks. |
| **`Shift + /`** | **Step Backward** | Decouples index tracking pointers backward to re-execute or correct previous item transactions. |
| **`Ctrl + R`** | **System Reset** | Flushes the entire in-memory list and recalibrates index states to zero. |
| **`Ctrl + Shift + E`**| **Workflow Toggle** | Globally enables/disables trailing post-paste events (`Enter` + `Mouse Click`) on the fly. |

## Why it exists
During high-pressure data entry tasks (such as university course registration periods or repetitive spreadsheet form filling), manual copy-pasting slows throughput due to continuous context switching. This tool decouples the user from constant window swapping by allowing safe pre-buffering of variables.
