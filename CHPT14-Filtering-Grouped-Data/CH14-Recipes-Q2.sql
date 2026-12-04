SELECT Recipe_Classes.RecipeClassDescription, COUNT(Recipes.RecipeID) AS NumOfRecipes
FROM Recipe_Classes
INNER JOIN Recipes
    ON Recipe_Classes.RecipeClassID=Recipes.RecipeClassID
GROUP BY Recipe_Classes.RecipeClassDescription
HAVING COUNT(Recipes.RecipeID) >= 2