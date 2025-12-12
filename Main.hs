-- Main.hs
-- Final example runner for ArtLang.

module Main where

import ArtLangSyntax
import ArtLangEval
import Text.XHtml (black)

-- Main runs two example programs (sunnyScene and nightScene)
main :: IO ()
main = do
    putStrLn "=== SUNNY SCENE ==="
    evalProgram sunnyScene

    putStrLn "\n=== NIGHT SCENE ==="
    evalProgram nightScene


-- --------------------------------------------------
-- Example 1: Sunny Scene (abstract flowers in grass)
-- --------------------------------------------------
sunnyScene :: Program
sunnyScene =
  Program
    (Canvas 100 100)            -- canvas width x height
    (Background SkyBlue)        -- sky background
    (Ground Green 20)           -- green grass strip
    [ Draw Circle Yellow (Pos 80 80) (Size 12 12)     -- sun

      -- abstract flowers (simple colorful shapes near ground)
    , Draw Circle Pink   (Pos 15 12) (Size 3 3)
    , Draw Circle Purple (Pos 30 10) (Size 3 3)
    , Draw Circle Orange (Pos 45 11) (Size 3 3)
    , Draw Square Red    (Pos 60 13) (Size 3 3)
    ]


-- --------------------------------------------------
-- Example 2: Night Scene (moon + stars)
-- --------------------------------------------------
nightScene :: Program
nightScene =
  Program
    (Canvas 100 100)
    (Background DarkBlue)
    (Ground DimGray 20)
    [ Draw Circle White (Pos 80 80) (Size 15 15)       -- moon

    , Draw Star Yellow (Pos 20 70) (Size 5 5)
    , Draw Star Yellow (Pos 40 65) (Size 5 5)
    , Draw Star Yellow (Pos 60 75) (Size 5 5)

    , Draw Triangle Purple (Pos 50 30) (Size 20 25)
    ]



-- --------------------------------------------------
-- Custom Example : Abstract Art
-- --------------------------------------------------
abstractArt :: Program
abstractArt =
  Program
    (Canvas 100 100)
    (Background Blue)
    (Ground Green 15)
    [ Draw Circle Red     (Pos 20 80) (Size 10 10)
    , Draw Square Blue    (Pos 50 50) (Size 15 15)
    , Draw Triangle Green (Pos 80 20) (Size 20 25)
    , Draw Star Yellow    (Pos 70 70) (Size 8 8)
    ]
