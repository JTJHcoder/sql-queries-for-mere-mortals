SELECT Ingredients.IngredientName, COUNT(Recipe_Ingredients.IngredientID) AS NumOfRecipes
FROM Ingredients
FULL OUTER JOIN Ingredient_Classes
    ON Ingredients.IngredientClassID = Ingredient_Classes.IngredientClassID
FULL OUTER JOIN Recipe_Ingredients
    ON Ingredients.IngredientID = Recipe_Ingredients.IngredientID
WHERE Ingredient_Classes.IngredientClassDescription = 'Meat'
GROUP BY Ingredients.IngredientName

/*
Qn prob misprint. Should return 11 rows only as only 11 meat ingredients. not 27.
This does not filter out non-recipe ingredients
*/