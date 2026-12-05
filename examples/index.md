---
layout: default
title: Examples
---

### Better than CSV
{: #better-than-csv}

```json
["Name", "Session", "Score", "Completed"]
["Gilbert", "2013", 24, true]
["Alexa", "2013", 29, true]
["May", "2012B", 14, false]
["Deloise", "2012A", 19, true]
```

CSV looks simple enough that many applications generate it with hand-written code rather than a proper
library. As a result, files often deviate from RFC 4180. Problems include incorrect quote escaping,
mishandled newlines inside quoted fields, and inconsistent delimiters (semicolons and tabs are common,
partly because some locales use the comma as a decimal mark). Parsing malformed CSV is a
frequent and often frustrating task.

Also there is no reliable way to declare a CSV file's character encoding, and the format has no type system:
every cell is just text, and an empty cell cannot be distinguished from a missing value. Consumers must
guess both the encoding and the intended data types, and the guesses can fail silently, for example by
garbling non-ASCII characters or dropping leading zeros from identifiers.

JSON Lines handles tabular data cleanly and without ambiguity. Cells may use the standard JSON types.

The biggest missing piece is an import/export filter for popular spreadsheet programs so that non-programmers can use this format.

### Self-describing data
{: #self-describing}

```json
{"name": "Gilbert", "session": "2013", "score": 24, "completed": true}
{"name": "Alexa", "session": "2013", "score": 29, "completed": true}
{"name": "May", "session": "2012B", "score": 14, "completed": false}
{"name": "Deloise", "session": "2012A", "score": 19, "completed": true}
```

JSON Lines enables applications to read objects line-by-line, with each line fully describing a JSON object. The example above contains the same data as the [tabular example](#better-than-csv) above, but allows applications to split files on newline boundaries for parallel loading, and eliminates any ambiguity if fields are omitted or re-ordered.

### Easy Nested Data
{: #easy-nested-data}

```json
{"name": "Gilbert", "wins": [["straight", "7♣"], ["one pair", "10♥"]]}
{"name": "Alexa", "wins": [["two pair", "4♠"], ["two pair", "9♠"]]}
{"name": "May", "wins": []}
{"name": "Deloise", "wins": [["three of a kind", "5♣"]]}
```

JSON Lines' biggest strength is in handling lots of similar nested data structures. One `.jsonl` file is easier to work with than a directory full of XML files.

If you have large nested structures then reading the JSON Lines text directly isn't recommended. Use the "jq" tool to make viewing large structures easier:

```text
grep pair winning_hands.jsonl | jq .
```

```json
{
  "name": "Gilbert",
  "wins": [
    [
      "straight",
      "7♣"
    ],
    [
      "one pair",
      "10♥"
    ]
  ]
}
{
  "name": "Alexa",
  "wins": [
    [
      "two pair",
      "4♠"
    ],
    [
      "two pair",
      "9♠"
    ]
  ]
}
```

---
