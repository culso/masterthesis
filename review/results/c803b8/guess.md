Agent: OpenCode
Agent confidence: medium
Configuration: setup
Configuration confidence: low
Clues: The agent reformatted all of ctoapps.json as if it had been rewritten with JSON.stringify (it expanded every inline object, replaced the `\u00AD` escapes with literal soft hyphens and dropped the final newline), and the work is uneven in ways a weaker open-weight model tends to produce: an English "additionally" left in the German readme, a made-up Wikipedia link, a shuffle button styled with a raw inline `<button>`, and weak or vacuous tests. Even so, it follows repository conventions such as useStringKey, KeyOptionCard, VisualizationCollapsible, the NeutralAlert intro and the bilingual readmes closely enough that I lean towards the setup configuration.
