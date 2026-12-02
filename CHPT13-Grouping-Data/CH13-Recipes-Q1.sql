SELECT Ingredients.IngredientName, SUM(Recipe_Ingredients.Amount) AS Amt, Measurements.MeasurementDescription
FROM Recipe_Ingredients
INNER JOIN Ingredients
    ON Recipe_Ingredients.IngredientID=Ingredients.IngredientID
INNER JOIN Measurements
    ON Recipe_Ingredients.MeasureAmountID = Measurements.MeasureAmountID
GROUP BY Ingredients.IngredientName, Measurements.MeasurementDescription
ORDER BY Amt DESC

/*
We want all Recipe_Ingredients thats why inner join is on recipe ingredients in both cases.
*/