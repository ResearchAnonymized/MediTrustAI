# How MediTrustAI works

This note is for a reader who wants the path through the code, not only the project summary.

## Processing screen

Start with `gui/src/app.py`. It builds a Gradio app with six tabs:

1. Data Anonymization
2. Data De-anonymization
3. Data Translation
4. Text Summarization
5. Prompt Engineering
6. Critical Analysis

Each tab calls a function in `gui/src/gradio_interfaces.py`. That file adds the module folders to `sys.path` and imports the real functions.

`gui/src/gradio_interfaces.py` also defines extra tabs that are not mounted by `app.py`:

- file anonymisation
- fine-tuning
- Finnish answer
- summary verification

Those extra tabs are available if the tabbed interface at the bottom of `gradio_interfaces.py` is launched directly.

## Anonymisation path

1. The screen sends text to `anonymize_text`.
2. Presidio analyser marks likely personal entities.
3. Faker writes replacement values.
4. The screen shows the replaced text.

De-anonymisation needs a mapping. The current demo builds a small hard-coded mapping, so it is a demonstration of the reverse step, not a full audit trail.

## Summarisation path

1. The screen sends the note and the selected options to `summarize_text`.
2. `t5-small` generates a summary.
3. Sentence embeddings drop near-duplicate sentences.
4. The function can append reminders when medications, allergies, or lab results are not mentioned.
5. `verify_summary_accuracy` compares the summary with the source and returns accuracy, relevance, consistency, and a validity flag.

The check is useful as a prototype signal. It does not prove that a summary is clinically safe.

## Translation path

`translate_text` loads `Helsinki-NLP/opus-mt-en-fi` and returns Finnish text. The Finnish answer helper currently translates the input and then returns a fixed example sentence.

## Role demo

`hospital_management.py` loads `data/TestData.xlsx` and lets a user look up a row by identifier. The researcher view returns summary statistics. This demo is separate from the processing tabs.

## What not to expect yet

Prescription validation, conversation processing, and synthetic data generation are named in the original project description, but the corresponding source files in this snapshot are empty. Prompt engineering and critical analysis currently return placeholder strings.
