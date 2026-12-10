┌───────┬────────────┬─────────┬───────────┬───────────┬───────────┬───────────┬───────────┬───────────┬───────────┬───────────┐
│ FIPS  │   County   │  State  │ SY2017_18 │ SY2018_19 │ SY2019_20 │ SY2020_21 │ SY2021_22 │ SY2022_23 │ SY2023_24 │ SY2024_25 │
│ int64 │  varchar   │ varchar │  varchar  │  double   │  varchar  │  varchar  │  varchar  │  double   │  double   │  double   │
├───────┼────────────┼─────────┼───────────┼───────────┼───────────┼───────────┼───────────┼───────────┼───────────┼───────────┤
│  NULL │ Anchorage  │ AK      │ NULL      │      NULL │ NULL      │ NULL      │ NULL      │      NULL │      NULL │      0.76 │
│  NULL │ Gulf Coast │ AK      │ NULL      │      NULL │ NULL      │ NULL      │ NULL      │      NULL │      NULL │      0.73 │
│  NULL │ Interior   │ AK      │ NULL      │      NULL │ NULL      │ NULL      │ NULL      │      NULL │      NULL │      0.62 │
│  NULL │ Mat-Su     │ AK      │ NULL      │      NULL │ NULL      │ NULL      │ NULL      │      NULL │      NULL │      0.74 │
│  NULL │ Northern   │ AK      │ NULL      │      NULL │ NULL      │ NULL      │ NULL      │      NULL │      NULL │      0.94 │
└───────┴────────────┴─────────┴───────────┴───────────┴───────────┴───────────┴───────────┴───────────┴───────────┴───────────┘
┌───────────────────┐
│        mmr        │
│                   │
│ FIPS      bigint  │
│ County    varchar │
│ State     varchar │
│ SY2017_18 varchar │
│ SY2018_19 double  │
│ SY2019_20 varchar │
│ SY2020_21 varchar │
│ SY2021_22 varchar │
│ SY2022_23 double  │
│ SY2023_24 double  │
│ SY2024_25 double  │
└───────────────────┘
┌───────────┐
│ SY2019_20 │
│  varchar  │
├───────────┤
│ 0.982*    │
│ 0.983*    │
│ 0.979*    │
└───────────┘
┌─────────┬───────────────┬───────────┐
│  State  │    County     │ SY2024_25 │
│ varchar │    varchar    │  double   │
├─────────┼───────────────┼───────────┤
│ TX      │ Blanco        │  0.860465 │
│ TX      │ Borden        │  0.882353 │
│ TX      │ Brewster      │  0.839506 │
│ TX      │ Burnet        │  0.881002 │
│ TX      │ Childress     │   0.84127 │
│ TX      │ Clay          │  0.891892 │
│ TX      │ Collingsworth │  0.878049 │
│ TX      │ Dawson        │     0.875 │
│ TX      │ Dickens       │  0.888889 │
│ TX      │ Gaines        │  0.772563 │
│ TX      │ Garza         │  0.864865 │
│ TX      │ Hall          │  0.777778 │
│ TX      │ Hamilton      │  0.895833 │
│ TX      │ Hartley       │  0.766667 │
│ TX      │ Hill          │  0.892857 │
│ TX      │ Irion         │  0.652174 │
│ TX      │ Jack          │  0.835294 │
│ TX      │ Jeff Davis    │     0.875 │
│ TX      │ Lipscomb      │   0.72093 │
│ TX      │ Llano         │  0.895522 │
│ TX      │ Mitchell      │      0.84 │
│ TX      │ Montague      │      0.87 │
│ TX      │ Oldham        │  0.842105 │
│ TX      │ Parker        │  0.898144 │
│ TX      │ Pecos         │  0.799699 │
│ TX      │ Sabine        │  0.893939 │
│ TX      │ San Augustine │  0.898551 │
│ TX      │ Somervell     │  0.895105 │
│ TX      │ Travis        │  0.867026 │
│ TX      │ Upshur        │  0.896907 │
└─────────┴───────────────┴───────────┘
  30 rows                   3 columns
┌─────────┬─────────┬───────────┐
│  State  │ County  │ SY2024_25 │
│ varchar │ varchar │  double   │
├─────────┼─────────┼───────────┤
│ NE      │ Hayes   │     0.375 │
│ ID      │ Camas   │       0.4 │
│ ID      │ Boise   │      0.45 │
└─────────┴─────────┴───────────┘
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│            0 │
└──────────────┘
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│          357 │
└──────────────┘
┌──────────────┬──────────────────┬────────────────┬────────────────┬────────────────────┬───────────────────┐
│ count_star() │ count(SY2024_25) │ min(SY2024_25) │ max(SY2024_25) │   avg(SY2024_25)   │ median(SY2024_25) │
│    int64     │      int64       │     double     │     double     │       double       │      double       │
├──────────────┼──────────────────┼────────────────┼────────────────┼────────────────────┼───────────────────┤
│         2835 │             2719 │          0.375 │            1.0 │ 0.9106684011419638 │          0.925647 │
└──────────────┴──────────────────┴────────────────┴────────────────┴────────────────────┴───────────────────┘
┌─────────┬───────┬──────────┬────────┐
│  State  │ units │ measured │  med   │
│ varchar │ int64 │  int64   │ double │
├─────────┼───────┼──────────┼────────┤
│ NY      │    62 │       62 │  0.997 │
│ CT      │    17 │        9 │  0.983 │
│ MS      │    82 │       82 │  0.983 │
│ ME      │    16 │       16 │  0.974 │
└─────────┴───────┴──────────┴────────┘
┌─────────┬────────────────┬───────────────────┐
│  State  │     County     │ median(SY2024_25) │
│ varchar │    varchar     │      double       │
├─────────┼────────────────┼───────────────────┤
│ AL      │ Chambers       │            0.9705 │
│ AL      │ Choctaw        │            0.8977 │
│ AL      │ Cullman        │             0.938 │
│ AL      │ Lamar          │            0.9636 │
│ AL      │ Marshall       │            0.9666 │
│ AL      │ Russell        │            0.9461 │
│ AL      │ Sumter         │               1.0 │
│ AL      │ Tallapoosa     │            0.9727 │
│ AL      │ Tuscaloosa     │            0.9272 │
│ AL      │ Washington     │            0.9275 │
│ CA      │ Amador         │            0.9532 │
│ CA      │ Lassen         │           0.95103 │
│ CA      │ Santa Cruz     │           0.91092 │
│ CA      │ Shasta         │           0.94368 │
│ CO      │ Delta          │               0.8 │
│ CO      │ Gunnison       │            0.8456 │
│ CO      │ Lake           │             0.875 │
│ CO      │ Lincoln        │            0.8644 │
│ CO      │ Saguache       │            0.8116 │
│ CT      │ Western        │             0.983 │
│ ·       │    ·           │                ·  │
│ ·       │    ·           │                ·  │
│ ·       │    ·           │                ·  │
│ TX      │ Mitchell       │              0.84 │
│ TX      │ Montague       │              0.87 │
│ TX      │ Reeves         │          0.986047 │
│ UT      │ Carbon         │          0.875486 │
│ UT      │ Summit         │          0.892788 │
│ VA      │ Appomattox     │              0.93 │
│ VA      │ Fairfax County │              0.91 │
│ VA      │ Henry          │             0.918 │
│ VA      │ King and Queen │             0.907 │
│ VA      │ Nelson         │             0.854 │
│ VA      │ Northumberland │             0.904 │
│ VA      │ Page           │             0.966 │
│ VA      │ Prince Edward  │               1.0 │
│ VA      │ Newport News   │             0.875 │
│ VT      │ Washington     │              0.93 │
│ WI      │ Grant          │              0.82 │
│ WI      │ Ozaukee        │              0.89 │
│ WI      │ Richland       │              0.72 │
│ WV      │ Kanawha        │              NULL │
│ WV      │ Raleigh        │              NULL │
└─────────┴────────────────┴───────────────────┘
  2835 rows (40 shown)               3 columns
