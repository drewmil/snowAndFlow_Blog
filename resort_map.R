ski_resorts <- data.frame(
  resort = c(
    'Steamboat',
    'Winter Park',
    'Vail',
    'Beaver Creek',
    'Copper Mountain',
    'Breckenridge',
    'Keystone',
    'A-Basin',
    'Loveland',
    'Aspen Snowmass',
    'Telluride',
    'Wolf Creek',
    'Monarch',
    'Eldora',
    'Silverton'
  ),
  longitude = c(
    -106.804, -105.762, -106.374, -106.516,
    -106.149, -106.059, -105.934, -105.871,
    -105.897, -106.817, -107.846, -106.793,
    -106.331, -105.582, -107.665
  ),
  latitude = c(
    40.457, 39.886, 39.640, 39.604,
    39.502, 39.481, 39.604, 39.642,
    39.680, 39.191, 37.937, 37.474,
    38.512, 39.937, 37.884
  )
  )

forest <- "#52665A"
rust <- "#A65F42"
paper <- "#F2EFE6"
charcoal <- "#343832"
tan <- "#A99B7C"

resort_map <- leaflet(ski_resorts) %>%
  addTiles(
    urlTemplate = "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
    attribution = '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
  ) %>%
  setView(
    lng = -106.5,
    lat = 39.0,
    zoom = 7
  ) %>%
  addCircleMarkers(
    lng = ~longitude,
    lat = ~latitude,
    radius = 6,
    stroke = TRUE,
    weight = 1.5,
    color = paper,
    fillColor = forest,
    fillOpacity = 1,
    popup = ~paste0(
      "<div style='font-family:Georgia; color:",
      charcoal, ";'>",
      "<strong>", resort, "</strong>",
      "<br><span style='color:", rust,
      ";'>Colorado Ski Resort</span>",
      "</div>"
    ),
    label = ~resort
  )

resort_map
