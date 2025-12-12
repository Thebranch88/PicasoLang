-- ArtLangEval.hs
-- Semantics: evaluator that prints readable scene descriptions.
module ArtLangEval where

import ArtLangSyntax

-- Evaluate a full Program and print results.
-- We keep semantics simple: print canvas/background/ground and each Draw.
evalProgram :: Program -> IO ()
evalProgram (Program canvas bg ground stmts) = do
    putStrLn $ show canvas
    putStrLn $ show bg
    putStrLn $ show ground
    putStrLn "" 
    mapM_ (putStrLn . show) stmts
    putStrLn ""

-- Note: the Show instances defined in ArtLangSyntax control the exact format.
