
# Urban Accessibility and Walkability Analysis for Munich

A GIS-based study of (1) how accessible hospital services are for Munich's
population aged 60+, and (2) how walkable the Bogenhausen district is, using
the "5 D's" walkability framework.

## Overview

Munich has one of Germany's largest shares of older residents (~24% aged 60+).
This project combines two complementary analyses:

1. **Hospital accessibility for seniors** — multimodal (walking + transit)
   travel-time analysis from 19 hospital locations across the city
2. **Walkability of Bogenhausen** — a grid-based walkability index for one
   district, built from the 5 D's: Density, Diversity, Design, Destination
   Accessibility, and Distance to Transit

## Method

### Walkability (Bogenhausen)

- Grid cells generated from 2011 census population data
- Isochrones (800m / 10-min walking catchments) created per grid centroid in QGIS
- Five components scored independently, then combined via Z-scores into a
  single walkability index (Z-average) per grid cell:
  - **Density** — population per km² within each isochrone
  - **Diversity** — Simpson's Diversity Index across 10 POI categories (OSM)
  - **Design** — ratio of actual walkable catchment area to an idealized
    circular catchment, reflecting street network connectivity
  - **Destination Accessibility** — count of key POIs reachable per isochrone
  - **Distance to Transit** — proximity to and departure frequency of public
    transport stops

### Hospital Accessibility (Munich-wide)

- Hospital locations and pedestrian network: OpenStreetMap
- Public transit network (U-Bahn, S-Bahn, tram, bus): GTFS data
- Travel-time matrices: R5R (R5 Routing Engine for R)
- Two accessibility modes:
  - **Mode 1**: 10-min walk + 20-min public transit (30 min total)
  - **Mode 2**: 15-min walking only
- Walking speed set to 2.5 km/h to reflect older adults' typical pace
- POI accessibility (cafés, doctors, supermarkets, pharmacies) compared
  between walking and public transit catchments

## Key Findings

- High-walkability areas in Bogenhausen cluster around transit nodes and
  commercial centers; peripheral residential areas score lowest
- Hospital accessibility within 30 minutes varied widely — from under 1% to
  46.6% of the surrounding population, depending on location
- Public transit substantially extends the range of accessible amenities
  (cafés, pharmacies, supermarkets) compared to walking alone
- Findings support targeted, age-friendly transport and healthcare planning,
  particularly in low-walkability and low-accessibility areas

## Repository Contents

- `report/` — full written report (methodology, results, figures, references)
- `code/` — R5R routing script used to generate the travel-time matrix

## Tools

QGIS, R5R (R), OpenStreetMap, GTFS, Microsoft Excel (Z-score calculations)

## Author

Kiran Chataut — TUM School of Engineering and Design, Technical University of Munich
