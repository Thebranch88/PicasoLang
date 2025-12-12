-- ArtLangSyntax.hs
-- Abstract Syntax + Manual Show Instances (Final Submission)

module ArtLangSyntax where

-----------------------------------------
-- PROGRAM STRUCTURE
-----------------------------------------

-- A full program contains:
-- 1. Canvas (size)
-- 2. Background (Canvas Color)
-- 3. Ground (ground color + height)
-- 4. A list of drawing statements
data Program = Program Canvas Background Ground [Statement]


-----------------------------------------
-- CANVAS, BACKGROUND, GROUND
-----------------------------------------

data Canvas = Canvas Int Int
newtype Background = Background Color
data Ground = Ground Color Int


-----------------------------------------
-- STATEMENTS
-----------------------------------------

-- draw <shape> with <color> at (x,y) size (w,h)
data Statement
  = Draw Shape Color Position Size


-----------------------------------------
-- SHAPES
-----------------------------------------

data Shape
  = Circle
  | Square
  | Triangle
  | Rectangle
  | Star
  | Rhombus


-----------------------------------------
-- COLORS
-----------------------------------------

data Color
  = Red | Blue | Yellow | Green | Purple | Orange | Pink
  | White | DarkBlue | SkyBlue | DimGray


-----------------------------------------
-- POSITION & SIZE
-----------------------------------------

data Position = Pos Int Int
data Size = Size Int Int



--------------------------------------------------------------------
--                    MANUAL SHOW INSTANCES
-- These ensure your language prints readable output without deriving.
--------------------------------------------------------------------

--------------- Program -----------------
instance Show Program where
  show :: Program -> String
  show (Program c b g ss) =
    "Program:\n" ++
    show c ++ "\n" ++
    show b ++ "\n" ++
    show g ++ "\n" ++
    unlines (map show ss)


--------------- Canvas -------------------
instance Show Canvas where
  show :: Canvas -> String
  show (Canvas w h) =
    "Canvas " ++ show w ++ "x" ++ show h


--------------- Background ----------------
instance Show Background where
  show :: Background -> String
  show (Background c) =
    "Background " ++ show c


--------------- Ground ---------------------
instance Show Ground where
  show :: Ground -> String
  show (Ground c h) =
    "Ground color " ++ show c ++ " height " ++ show h


--------------- Statement ------------------
instance Show Statement where
  show :: Statement -> String
  show (Draw shape color pos size) =
    "Draw " ++ show shape ++
    " color " ++ show color ++
    " at " ++ show pos ++
    " size " ++ show size


--------------- Shape ----------------------
instance Show Shape where
  show :: Shape -> String
  show Circle    = "Circle"
  show Square    = "Square"
  show Triangle  = "Triangle"
  show Rectangle = "Rectangle"
  show Star      = "Star"


--------------- Color -----------------------
instance Show Color where
  show :: Color -> String
  show Red      = "Red"
  show Blue     = "Blue"
  show Yellow   = "Yellow"
  show Green    = "Green"
  show Purple   = "Purple"
  show Orange   = "Orange"
  show Pink     = "Pink"
  show White    = "White"
  show DarkBlue = "DarkBlue"
  show SkyBlue  = "SkyBlue"
  show DimGray  = "DimGray"


--------------- Position ---------------------
instance Show Position where
  show :: Position -> String
  show (Pos x y) =
    "(" ++ show x ++ "," ++ show y ++ ")"


--------------- Size -------------------------
instance Show Size where
  show :: Size -> String
  show (Size w h) =
    "(" ++ show w ++ "x" ++ show h ++ ")"
