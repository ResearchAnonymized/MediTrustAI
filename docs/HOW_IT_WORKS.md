# How MediTrustAI works

MediTrustAI is organised as a set of language modules behind Gradio screens. The screen collects the text, the chosen module processes it, and the result comes back to the same page.

## Start here

```bash
python gui/src/app.py
```

This opens the processing screen in `gui/src/app.py`. Each tab calls a function in `gui/src/gradio_interfaces.py`, and that file calls the matching module.

## Summarise a note

1. The screen sends the note to `summarize_text` in `text_summarization/src/summarizer.py`.
2. `t5-small` writes a short summary.
3. Sentence embeddings remove near-duplicate sentences.
4. The summary can keep attention on medications, allergies, and lab results.
5. `verify_summary_accuracy` compares the summary with the original note and returns a similarity result.

## Anonymise a note

1. The screen sends the text to `anonymize_text` in `data_anonymization/src/faker_anonymizer.py`.
2. Presidio marks personal entities such as names, phones, and emails.
3. Faker writes replacement values.
4. The screen shows the anonymised text.

The same module can restore values when a mapping is supplied.

## Translate to Finnish

`translate_text` in `data_translation/src/data_translation.py` loads `Helsinki-NLP/opus-mt-en-fi` and returns the Finnish text.

## Open the role screens

```bash
python gui/src/hospital_management.py
```

This loads `data/TestData.xlsx` and opens three views:

- Doctor: look up a sample record
- Patient: view a sample record
- Researcher: view summary statistics

## Adapt a model

`llm_fine_tuning/src/fine_tune_model.py` loads a named model and dataset, trains, and saves the result to an output folder.

## Retrieval demo

`databricks_demo/RAG_chatbot.py` and `databricks_demo/chatbot_GUI.py` contain the Databricks notebook sources for vector search and the chatbot screen.
