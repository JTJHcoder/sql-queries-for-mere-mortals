SELECT STRecipes.RecipeClassDescription, SUM(STRecipes.Amount) AS TotalSalt
FROM 
    (SELECT Recipe_Classes.RecipeClassDescription, Recipe_Ingredients.Amount
    FROM Recipe_Classes
    INNER JOIN Recipes
        ON Recipe_Classes.RecipeClassID=Recipes.RecipeClassID
    INNER JOIN Recipe_Ingredients
        ON Recipes.RecipeID=Recipe_Ingredients.RecipeID
    INNER JOIN Ingredients
        ON Recipe_Ingredients.IngredientID=Ingredients.IngredientID
    INNER JOIN Measurements
        ON Recipe_Ingredients.MeasureAmountID=Measurements.MeasureAmountID
    WHERE Ingredients.IngredientName = 'Salt'
        AND Measurements.MeasurementDescription='Teaspoon') AS STRecipes
GROUP BY STRecipes.RecipeClassDescription
HAVING SUM(STRecipes.Amount) > 3 --Recipe Class that need more than 3 teaspoon of salt

/*
Measurement is based of the recipes ones so should use recipe_ingredients one
inner query gets all the teaspoons of salt from all recipes regardless of class.
*/