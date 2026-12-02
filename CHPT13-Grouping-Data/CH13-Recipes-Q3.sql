SELECT Ingredients.IngredientName, 
    (SELECT COUNT(Recipe_Ingredients.RecipeID) 
    FROM Recipe_Ingredients
    WHERE Ingredients.IngredientID = Recipe_Ingredients.IngredientID) AS NumRecipes
FROM Ingredients
WHERE Ingredients.IngredientID IN
    (SELECT I2.IngredientID
    FROM Ingredients AS I2
    INNER JOIN Ingredient_Classes
        ON I2.IngredientClassID = Ingredient_Classes.IngredientClassID
    WHERE Ingredient_Classes.IngredientClassDescription = 'Meat')


/*
Count of all Meat ingredients even if they may not be included in a given recipe
Those not included are thus 0.
*/