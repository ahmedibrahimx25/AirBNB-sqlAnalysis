# Summary and Conclusion

## Summary

This project analyzed the Airbnb Open Data for New York City, focusing on data cleaning, transformation, and advanced SQL analytics to extract actionable insights. The main steps included:

- **Data Cleaning:**
  - Removed records with missing or invalid location, price, and essential categorical fields.
  - Standardized price and dropped columns with no useful data.

- **Data Transformation:**
  - Engineered new features such as price per review and extracted year from the last review date.
  - Normalized minimum nights to cap extreme values.

- **Advanced Analysis:**
  - Identified the top 10 most expensive neighbourhoods by average price.
  - Determined the most common room types and their distribution.
  - Analyzed review activity by neighbourhood group.
  - Explored the correlation between price and number of reviews.
  - Categorized listings by their annual availability.

## Key Findings

- **Neighbourhoods:** Certain neighbourhoods command significantly higher average prices, indicating premium locations for short-term rentals.
- **Room Types:** 'Entire home/apt' is the most common and in-demand room type, followed by private rooms.
- **Review Activity:** Some neighbourhood groups have much higher review activity, suggesting greater guest turnover or popularity.
- **Price vs. Reviews:** The correlation between price and number of reviews is weak, indicating that higher-priced listings do not necessarily receive more reviews.
- **Availability:** Listings are distributed across all availability categories, with a notable portion having high or full-year availability.

## Conclusion

The analysis provides valuable insights into the dynamics of the NYC Airbnb market. Premium neighbourhoods and entire apartments dominate the market, while review activity and availability vary widely. These findings can inform hosts, guests, and policymakers about pricing strategies, market demand, and potential areas for further investigation.

Future work could include time-series analysis of price trends, deeper exploration of host behavior, and integration with external datasets (e.g., tourism statistics) for richer insights.
