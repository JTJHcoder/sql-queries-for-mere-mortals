SELECT Recipes.RecipeTitle
FROM Recipes 
INNER JOIN Recipe_Ingredients
    ON Recipes.RecipeID = Recipe_Ingredients.RecipeID
INNER JOIN Ingredients
    ON Recipe_Ingredients.IngredientID = Ingredients.IngredientID
WHERE Ingredients.IngredientName = 'Garlic'
    AND Recipe_Ingredients.Amount = (
        SELECT MAX(R2.Amount)
        FROM Recipe_Ingredients AS R2
        INNER JOIN Ingredients AS I2
            ON R2.IngredientID = I2.IngredientID
        WHERE I2.IngredientName = 'Garlic'
    )