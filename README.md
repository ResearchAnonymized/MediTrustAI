# MediTrustAI

**A clinician-facing assistant for medical text.**  
MediTrustAI helps a reader turn a long healthcare note into a shorter summary, hide personal identifiers, translate English text into Finnish, and check that a summary still matches the source.

This repository is the maintained public copy of [wasimsse/MediTrustAI](https://github.com/wasimsse/MediTrustAI).

## Why it exists

Clinical notes are long, multilingual, and full of personal details. MediTrustAI puts the useful language tools on one screen so a doctor, patient, or researcher can work with the text directly.

| Task | What you get |
| --- | --- |
| Summarise | A short version of a medical note, with optional focus on medications, allergies, and lab results |
| Anonymise | Names, phones, emails, and similar identifiers replaced before the text is shared |
| Translate | English medical text rendered in Finnish |
| Verify | A similarity check that compares a summary with the original note |
| Review by role | Doctor, patient, and researcher screens over sample records |

## How it works

```mermaid
flowchart LR
    A[Medical note or sample file] --> B[Gradio screen]
    B --> C[Choose a task]
    C --> D[Anonymise]
    C --> E[Summarise]
    C --> F[Translate]
    C --> G[Verify]
    D --> H[Clear result]
    E --> H
    F --> H
    G --> H
```

1. Open the Gradio interface.
2. Choose the task.
3. Paste a note or load a sample file.
4. Read the result on the same screen.

## Features

### Record summarisation
`text_summarization/src/summarizer.py` uses `t5-small` to summarise a note. It removes near-duplicate sentences and can keep attention on medications, allergies, and lab results. A second step compares the summary with the source using sentence embeddings.

### Privacy-preserving text handling
`data_anonymization/src/faker_anonymizer.py` uses Microsoft Presidio to detect personal entities and Faker to write replacement values. The same module can reverse a replacement when a mapping is supplied.

### English to Finnish translation
`data_translation/src/data_translation.py` uses the MarianMT model `Helsinki-NLP/opus-mt-en-fi` to translate medical text.

### Role-based screens
`gui/src/hospital_management.py` opens doctor, patient, and researcher views over the sample spreadsheet in `data/TestData.xlsx`.

### Model adaptation and retrieval demo
`llm_fine_tuning/src/fine_tune_model.py` fine-tunes a language model on a named dataset. `databricks_demo/` contains the retrieval-augmented chatbot notebook sources.

## See it in the code

```text
gui/                      Gradio screens
text_summarization/       Summariser and tests
data_anonymization/       Anonymisation, de-anonymisation, and tests
data_translation/         English to Finnish translation and tests
llm_fine_tuning/          Fine-tuning script and tests
databricks_demo/          Retrieval chatbot notebook sources
data/                     Sample spreadsheet for the role screens
docs/HOW_IT_WORKS.md      Step-by-step path through the code
```

## Quick start

```bash
git clone https://github.com/ResearchAnonymized/MediTrustAI.git
cd MediTrustAI
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python -m spacy download en_core_web_sm
python gui/src/app.py
```

The first run downloads the summarisation, similarity, and translation models.

Open the role screens with:

```bash
python gui/src/hospital_management.py
```

Or run the setup script:

```bash
bash scripts/setup.sh
```

## Walkthrough

For the path from the screen to each module, read [docs/HOW_IT_WORKS.md](docs/HOW_IT_WORKS.md).

## License

MIT License. See [LICENSE](LICENSE).

## Origin

Original repository: [https://github.com/wasimsse/MediTrustAI](https://github.com/wasimsse/MediTrustAI)  
Maintained copy: [https://github.com/ResearchAnonymized/MediTrustAI](https://github.com/ResearchAnonymized/MediTrustAI)
