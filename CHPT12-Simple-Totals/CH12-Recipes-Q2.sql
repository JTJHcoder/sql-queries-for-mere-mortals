SELECT COUNT(Recipes.RecipeID) AS NumMainCourse
FROM Recipes
INNER JOIN Recipe_Classes
    ON Recipes.RecipeClassID=Recipes.RecipeClassID
WHERE Recipe_Classes.RecipeClassDescription = 'Main course'