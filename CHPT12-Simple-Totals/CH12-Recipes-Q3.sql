SELECT SUM(Recipe_Ingredients.Amount) AS TotalTeaspoonSalt
FROM Recipe_Ingredients
WHERE Recipe_Ingredients.IngredientID = (
    SELECT Ingredients.IngredientID
    FROM Ingredients
    INNER JOIN Measurements
        ON Ingredients.MeasureAmountID=Measurements.MeasureAmountID
    WHERE Ingredients.IngredientName = 'Salt'
        AND Measurements.MeasurementDescription = 'Teaspoon'
    )