# MediTrustAI

MediTrustAI is a research prototype for healthcare language tools. It explores how a clinician-facing assistant could summarise records, hide personal identifiers, translate medical text, and check a generated summary against the source note.

This repository is the maintained public copy of the original project: [wasimsse/MediTrustAI](https://github.com/wasimsse/MediTrustAI).

> MediTrustAI is a prototype. It is not a medical device, not a clinical decision system, and not approved for patient care.

## What a reader should understand first

The project is a collection of small Python modules plus Gradio screens. A user pastes or loads text, one module processes it, and the screen shows the result.

```mermaid
flowchart LR
    A[Clinical text or sample file] --> B[Gradio screen]
    B --> C{Chosen task}
    C --> D[Anonymise identifiers]
    C --> E[Summarise the note]
    C --> F[Translate English to Finnish]
    C --> G[Check summary against source]
    D --> H[Result on screen]
    E --> H
    F --> H
    G --> H
```

The working path today is:

1. Open a Gradio interface.
2. Choose a task, such as anonymisation or summarisation.
3. Paste text or upload a sample file.
4. Read the model output and, for summarisation, the similarity check.

## What is implemented

| Area | What the code does | Where to look | Status |
| --- | --- | --- | --- |
| Text anonymisation | Finds names, phones, emails, and similar identifiers with Presidio, then replaces them with Faker values | `data_anonymization/src/` | Working prototype |
| Record summarisation | Summarises a note with `t5-small`, then compares the summary with the source using sentence embeddings | `text_summarization/src/summarizer.py` | Working prototype |
| Translation | Translates English medical text to Finnish with MarianMT | `data_translation/src/data_translation.py` | Working prototype |
| Processing screen | Gradio tabs for anonymise, translate, summarise, and verify | `gui/src/app.py`, `gui/src/gradio_interfaces.py` | Working prototype |
| Role demo | Doctor, patient, and researcher screens over a sample Excel file | `gui/src/hospital_management.py` | Demo only |
| Summary check | Scores whether a summary stays close to the source text | `text_summarization/src/summarizer.py` | Heuristic check |
| Fine-tuning | Script that fine-tunes a causal language model on a named dataset | `llm_fine_tuning/src/fine_tune_model.py` | Needs a dataset and compute |
| Databricks RAG demo | Notebook sources for vector search and a chatbot screen | `databricks_demo/` | Needs a Databricks workspace |
| Prompt helper | Returns a placeholder prompt string | `prompt_engineering/src/prompt_engine.py` | Stub |
| Critical analysis | Returns a placeholder analysis string | `critical_analysis/src/analysis.py` | Stub |
| Prescription validation | Folder is present | `prescription_validation/` | Not implemented yet |
| Conversation processing | Folder is present | `conversation_component/` | Not implemented yet |
| Synthetic data generation | Folder is present | `data_generation/` | Not implemented yet |

## How the main tasks work

### 1. Anonymisation

`faker_anonymizer.py` uses Microsoft Presidio to detect personal entities, then writes replacement values. The same module can reverse a replacement when a mapping is supplied. This is a privacy experiment on sample text. It is not a completed GDPR compliance system.

### 2. Summarisation

`summarizer.py` loads `t5-small`, generates a short summary, drops near-duplicate sentences, and can remind the reader if medications, allergies, or lab results are missing from the summary. A second function scores the summary against the original note with `paraphrase-MiniLM-L6-v2`.

### 3. Translation

`data_translation.py` loads `Helsinki-NLP/opus-mt-en-fi` and translates English text into Finnish.

### 4. The screens

There are two Gradio entry points:

- `python gui/src/app.py` opens the processing tabs.
- `python gui/src/hospital_management.py` opens the doctor, patient, and researcher demo over `data/TestData.xlsx`.

`gui/src/MediTrustAI_GUI.py` is an earlier role-based login sketch.

## Repository map

```text
gui/                      Gradio screens
text_summarization/       Summariser and tests
data_anonymization/       Presidio and Faker anonymisers, plus tests
data_translation/         English to Finnish translation, plus tests
llm_fine_tuning/          Fine-tuning script and tests
databricks_demo/          Databricks notebook sources
prescription_validation/  Placeholder for later prescription checks
conversation_component/   Placeholder for later conversation processing
data_generation/          Placeholder for later synthetic data generation
prompt_engineering/       Placeholder prompt helper
critical_analysis/        Placeholder analysis helper
data/                     Sample spreadsheet used by the role demo
```

## Quick start

Use the `master` branch. That branch contains the code. The `main` branch is only a landing branch.

```bash
git clone --branch master https://github.com/ResearchAnonymized/MediTrustAI.git
cd MediTrustAI
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python -m spacy download en_core_web_sm
python gui/src/app.py
```

The first run downloads the summarisation, similarity, and translation models. Use sample text only. Do not paste real patient records into this prototype.

To open the role demo instead:

```bash
python gui/src/hospital_management.py
```

## Requirements

The current `requirements.txt` pins older machine-learning packages, including `torch==1.11.0` and `transformers==4.18.0`. Use a Python version that can install those pins. A fresh environment is safer than the `env/` folder that was committed in the original snapshot.

## Data and privacy

This repository contains sample spreadsheets and demo outputs from the original prototype. Treat them as demonstration files. Do not upload real clinical records, and do not treat any output as medical advice.

A longer walkthrough of the code path is in [docs/HOW_IT_WORKS.md](docs/HOW_IT_WORKS.md).

## Limitations

- Several folders are placeholders.
- The summary check is a similarity heuristic, not a clinical review.
- The Finnish answer tab currently returns a fixed example sentence after translation.
- The Databricks notebooks need workspace settings and a token supplied at runtime.
- The pinned dependencies are old and may need a matching Python version.

## License

This copy is released under the [MIT License](LICENSE).

## Citation and origin

Original repository: [https://github.com/wasimsse/MediTrustAI](https://github.com/wasimsse/MediTrustAI)

Maintained copy: [https://github.com/ResearchAnonymized/MediTrustAI](https://github.com/ResearchAnonymized/MediTrustAI)
