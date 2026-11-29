# Data Dictionary — `threadline_photos.npz`

*As provided by Threadline's data team.* Load it with
`data = np.load("threadline_photos.npz")`; each name below is one array.

| Array | Shape | Meaning |
|---|---|---|
| `train_images` | (20000, 28, 28) | Historical intake photos, grayscale, `uint8` pixel values 0–255 (0 = black background) |
| `train_labels` | (20000,) | Product line of each training photo, an integer 0–9 (names below) |
| `test_images` | (3000, 28, 28) | More historical intake photos, held out by the data team for testing |
| `test_labels` | (3000,) | Product line of each test photo |
| `pilot_images` | (2000, 28, 28) | Photos from last month's trial at the new central intake station (newer camera model) |
| `pilot_labels` | (2000,) | Product line of each pilot photo, labeled by staff |

## Product lines

| Label | Product line | Label | Product line |
|---|---|---|---|
| 0 | T-shirt/top | 5 | Sandal |
| 1 | Trouser | 6 | Shirt |
| 2 | Pullover | 7 | Sneaker |
| 3 | Dress | 8 | Bag |
| 4 | Coat | 9 | Ankle boot |

## Notes from the data team

- **Historical photos** (`train_images`, `test_images`) were taken at the
  intake station that handles each product line. Each station's camera stamps
  a small white registration dot near the edge of the frame, which the old
  conveyor used to line up the photo.
- Items are centered in the frame; large items can reach the edges.
