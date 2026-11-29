# Data Dictionary — `routed_stories_train.csv` and `routed_stories_holdout.csv`

*As provided by Wirefold's data team.* One row per routed story. Both files
have the same three columns.

| Column | Meaning |
|---|---|
| `story_id` | Archive ID of the story (`T…` = training file, `H…` = holdout file) |
| `story_text` | The story as stored in the routing archive. It starts with the queue code that the routing system stamps on a story when it is routed (for example `Q2 \| `), followed by the headline and body exactly as the wire service delivered them. Wire text is stored unedited, so it can contain leftover web formatting |
| `desk` | **Target.** The analyst desk the story was routed to: `World`, `Sports`, `Business`, or `Sci/Tech` |
