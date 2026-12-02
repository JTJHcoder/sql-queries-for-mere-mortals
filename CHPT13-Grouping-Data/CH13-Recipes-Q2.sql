SELECT Ingredients.IngredientName, COUNT(Recipe_Ingredients.RecipeID) AS NumOfRecipes
FROM Ingredients
INNER JOIN Ingredient_Classes
    ON Ingredients.IngredientClassID = Ingredient_Classes.IngredientClassID
INNER JOIN Recipe_Ingredients
    ON Ingredients.IngredientID = Recipe_Ingredients.IngredientID
WHERE Ingredient_Classes.IngredientClassDescription = 'Meat'
GROUP BY Ingredients.IngredientName