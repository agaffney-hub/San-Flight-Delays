---
layout: default
title: Data Dictionary
description: Definitions, sources, and known issues for the flight delay dataset.
permalink: /data-sources-methodology/data-dictionary/
---

# San Diego International (SAN) flights from January 1st, 2020 to December 31st, 2025\.   
## Total rows: 973,807. One row has 1 flight leg.

---

### **Flight Identity and Calendar**

| **Column** | **Type** | **Meaning** | **Source** |
| :---- | :---- | :---- | :---- |
| flight\_date | date | Scheduled local date of the flight | BTS |
| yr | integer | Year, 2020 to 2025 | BTS |
| quarter | integer | Calendar quarter, 1 to 4 | BTS |
| month | integer | Month, 1 to 12 | BTS |
| day\_of\_month | integer | Day of the month | BTS |
| day\_of\_week | integer | 1 \= Monday through 7=Sunday | BTS |
| carrier | text | Operating airline code, for example WN (Southwest) or OO (SkyWest). Regional partners  | BTS |
| airline\_id | integer | Department of Transportation airline ID, for example 19393 for Southwest | BTS |
| tail\_num | text | Aircraft registration number, for example N123AA. Blank for cancelled flights | BTS |
| flight\_num | text | Flight number of the operating carrier | BTS |
| origin\_airport\_id | integer | Airport ID of the origin flight. SAN is 14679 | BTS |
| origin | text | 3-letter origin airport code | BTS |
| dest\_airport\_id | integer | Airport ID of the destination | BTS |
| dest | text | 3-letter destination airport code | BTS |
| direction | text | Departure if origin is SAN, arrival if destination is SAN | Manually Added |
| other\_airport | text | Airport at the other end: the destination for departure, the origin for arrivals | Manually Added |
| scheduled\_hour\_at\_san | integer | Scheduled hour, 0 to 23 in local SAN time: departure hour for departures, arrival hour for arrival | Manually Added |

---

### **Departure:**

| **Column** | **Type** | **Meaning** | **Source** |
| :---- | :---- | :---- | :---- |
| crs\_dep\_time | integer | Scheduled departure, hhmm local time (730 \= 7:30 AM) | BTS |
| dep\_time | integer | Actual departure, hhmm local time. Blank for most cancelled flights | BTS |
| dep\_delay | decimal | Departure delay in minutes. Negative value \= early departure | BTS |
| dep\_delay\_new | decimal | Departure delay in minutes with early departures set to 0 | BTS |
| dep\_del15 | decimal | 1 if departure delay is 15 mins or more, else 0\.  | BTS |
| dep\_time\_blk | text | Scheduled departure hour block, for example 0600-0659 would be 6 AM to 6:59AM | BTS |
| taxi\_out | decimal | Minutes from gate to takeoff | BTS |
| wheels\_off | integer | Takeoff time, hhmm local time | BTS |

---

### **Arrival:**

| **Column** | **Type** | **Meaning** | **Source** |
| :---- | :---- | :---- | :---- |
| crs\_arr\_time | integer | Scheduled arrival, hhmm local time at the destination.This information is known in advance.  | BTS |
| arr\_time | integer | Actual arrival, hhmm local time | BTS |
| arr\_delay | decimal | Arrival delay in minutes. Negative means early | BTS |
| arr\_delay\_new | decimal | Arrival delay in minutes with early arrivals set to 0 | BTS |
| arr\_del15 | decimal | 1 if arrival delay is 15 mins or more, else 0\.  | BTS |
| arr\_time\_blk | text | Scheduled arrival hour block, for example 0600-0659 would be 6 AM to 6:59AM. This information is also known in advance.  | BTS |
| taxi\_in | decimal | Minutes from landing to gate | BTS |
| wheels\_on | integer | Landing time, hhmm local time | BTS |

###  **Flight status (duration and distance):**

| **Column** | **Type** | **Meaning** | **Source** |
| :---- | :---- | :---- | :---- |
| cancelled | decimal | 1 if cancelled, else 0\. 18,576 (1.9%) | BTS |
| cancelled \_code | text | A carrier, B weather, C national air system, D security, Blank if not cancelled | BTS |
| diverted | decimal | 1 if diverted to another airport, else 0\. 2,612 flights | BTS |
| Crs\_elapsed\_time | decimal | Scheduled gate-to-gate minutes | BTS |
| actual\_elapsed\_time | decimal | Actual gate-to-gate minutes (known only after the flight) | BTS |
| air\_time | decimal | Minutes in the air (known only after the flight) | BTS |
| distance | decimal | Route distance in miles.  | BTS |
| distance\_group | integer | 250-mile bands: 1 is under 250 miles, 11 is 2,500 or more | BTS |

---

###  **Delay Causes**
#### (this data is only known after the flight): Most of the rows are blank. This data will only appear on the flights that arrive 15 or more minutes late. The 5 columns add up to the arrival delay.**

| **Column** | **Type** | **Meaning** | **Source** |
| :---- | :---- | :---- | :---- |
| carrier\_delay | decimal | Minutes caused by the airline (crew, maintenance, cleaning, fueling) | BTS |
| weather\_delay | decimal | Minutes caused by extreme weather | BTS |
| nas\_delay | decimal | Minutes caused by the national air system (airport operations, traffic volume, air traffic control) | BTS |
| Security\_delay | decimal | Minutes caused by security events | BTS |
| late\_aircraft\_delay | decimal | Minutes caused by the previous flight of the same aircraft arriving late | BTS |

---

### **Weather at SAN** 
#### Daily values for the flight date, in metric units. Wind directions, peak gust, and sunshine have blanks. Data is daily, not hourly so it will not show conditions at the flight’s hour.**

| **Column** | **Type** | **Meaning** | **Unit** |
| :---- | :---- | :---- | :---- |
| tavg | decimal | Average temperature | °C |
| tmin | decimal | Lowest temperature | °C |
| tmax | decimal | Highest temperature | °C |
| prcp | decimal | Precipitation | mm |
| snow | decimal | Snow depth | mm |
| wdir | decimal | Average wind direction | degrees |
| wspd | decimal | Average wind speed | km/h |
| wpgt | decimal | Peak wind gust | km/h |
| pres | decimal | Air pressure | hPa |
| tsun | decimal | Sunshine duration | minutes |

---

### **Aircraft (from FAA Registry)**

| **Column** | **Type** | **Meaning** |
| :---- | :---- | :---- |
| aircraft\_manufacturer | text | Cleaned up maker name: Boeing, Airbus, etc. |
| aircraft\_family | text | Grouped model, for example 737-800, 737 MAX 8, A321neo, E175.  |
| aircraft\_model | text | Model name exactly as the FAA lists it |
| body\_type | text | Narrowbody, widebody, or regional jet |
| seats | integer | Seat count from the FAA reference file |
| num\_engines | integer | Number of engines |
| engine\_type | text | FAA code: 2 turbo-prop, 4 turbo-jet, 5-turbo-fan, etc. |
| engine\_thrust\_lbs | integer | Pounds of thrust. Filled only for jet engines (types 4, 5, 6\) |
| aircraft\_year\_built | integer | Year the aircraft was manufactured |
| aircraft\_source | text | Current if found in the current registry, deregistered if found in the deregistered file  |

---

### **Known Issues I Came Across:**

| **Issue** | **Size** | **What to do** |
| :---- | :---- | :---- |
| Aircraft columns blank | 12,402 flights (1.3%): 6,756 no tail number, 5,543 unmatched, 103 wrong matches removed | Treat those as missing. Don’t drop rows unless the model needs aircraft details |
| Aircraft family grouping | All flights with aircraft | Check against the aircraft\_model instead before drawing conclusions. I just tried to cluster these intro groups |
| Code D cancellations | 6,093 cancellations show in the report. But 98.9% of these are in March to May 2020\.  | Most likely COVID-era cancellation. Flagging so we know they are there. |
| Cancelled flights with departure times | 463 | Filter on cancelled  |
| Extreme delays | Max 3,348 (2.3 ish days). 4,178 flights over 3 hours | Report medians instead. A Cap or log-transform could be used for regression |
| Pandemic Years | 2020 and 2021 have way less flights | Consider this when splitting train and test data |
| Operating carrier only | All flights | SkyWest (OO) flights are sold as United, Delta, American, or Alaska.  |
| Weather is daily | All flights | Cannot capture conditions at the hour of the flight |
| Domestic reporting carrier only | All flights | Couldn’t find international data with this level of detail  |

