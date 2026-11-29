# Data Dictionary — `bloomwise_photos/`

*As provided by Bloomwise's data team.*

```
bloomwise_photos/
  train/
    foxglove/  passion_flower/  petunia/  rose/  water_lily/
  test/
    foxglove/  passion_flower/  petunia/  rose/  water_lily/
```

| Item | Meaning |
|---|---|
| Folder name | The flower in the photo (the label). Class index = alphabetical order: 0 foxglove, 1 passion_flower, 2 petunia, 3 rose, 4 water_lily |
| `train/` | 100 photos per flower, for training |
| `test/` | Photos held out for testing |
| File name | `<flower>_<number>.jpg`. The number is a catalog ID with no meaning beyond identifying the file |
| Image | Color JPEG, longest side 256 pixels; widths and heights vary from photo to photo |

## Notes from the data team

- The photos come from Bloomwise's photo library, shot by its field
  photographers in customers' and partners' gardens. Photographers usually
  take several frames of each plant, a second or two apart.
- To build the two folders, the data team split the photo library **at
  random**, photo by photo.
