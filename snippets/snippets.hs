-- Extracted TidalCycles prompts

hush

xfadeIn  2 1 $ "sergeXY" <| n (run "10 11 43 1") #pan rand

hush

xfade 1 $ "sergeXY!1024" |< n (run 1024) #pan (fast "100 300 400 100" $ sine)

xfade 1 $ "sergeXY!1024" |< n (1) #pan (fast "100 300 400 100" $ sine)

hush

xfade 1 $ "sergeXY!1024" |< n (1) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine)

xfade 1 $ "sergeXY!1011" |< n (1) #pan (fast "10 11 41" $ sine)

xfade 2 $ "sergeXY!1024" |< n (1) #pan (fast "10 11 41" $ sine)

xfade 3 $ "sergeXY!399" |< n (1) #pan (fast "10 11 41" $ sine)

xfade 3 $ "sergeXY!399" |< n (1) #pan (fast "10 22 31 40 11 41" $ sine)

xfade 4 $ "sergeXY!122" |< n (1) #pan (fast "10 22 31 40 11 41" $ sine)

d1 $ "sergeXY!1024" |< n (1) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps ("0.5 0.4 0.5 0.3 0.5 0.4" * 0.0004)

d2 $ silence

d3 $ silence

d1 $ "sergeXY!1024" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps ("0.5 0.4 0.5 0.3 0.5 0.4" * 0.0004)

d1 $ "sergeXY!1024" |< n (run "<101 2 1 34 443 5>") #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps ("0.5 0.4 0.5 0.3 0.5 0.4" * 0 .0004)

d1 $ "sergeXY!500" |< n (run "<101 2 1 34 443 5>") #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps ("0.5 0.4 0.5 0.3 0.5 0.4" * 0. 0004)

d1 $ "sergeXY!250" |< n (run "<101 2 1 34 443 5>") #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps ("0.5 0.4 0.5 0.3 0.5 0.4" * 0. 0004)

d1 $ "sergeXY!250" <| n (run "<101 2 1 34 443 5>") #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps ("0.5 0.4 0.5 0.3 0.5 0.4" * 0. 0004)

hush

hush

d1 $ "sergeXY" <| n (run 10)

hush

xfade 1 $ "sergeXY!1024" |< n (1) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps 0.5

hush

xfade 1 $ "sergeXY!1024" |< n (1) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps 0.5

hush

xfade 1 $ "sergeXY!1024" |< n (1) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps 0.5

xfade 2 $ "sergeXY!1011" |< n (110) #pan (fast 11 $ sine)

xfade 3 $ "sergeXY!101" |< n (110) #pan (fast 11 $ sine)

xfade 3 $ "sergeXY!1101" |< n (110) #pan (fast 11 $ sine)

xfade 3 $ "sergeXY!101" |< n (110) #pan (fast 11 $ sine)

xfade 3 $ "sergeXY!1101" |< n (110) #pan (fast 11 $ sine)

xfade 4 $ "sergeXY!101" |< n (110) #pan (fast 11 $ sine)

xfade 2 $ "sergeXY!1011" |< n (110) #pan (fast "11 300 401 50" $ sine)

xfade 3 $ "sergeXY!1101" |< n (110) #pan (fast "11 33 13 4140 33" $ sine)

xfade 4 $ "sergeXY!101" |< n (110) #pan (fast "11 2 33 40" $ sine)

xfade 4 $ "sergeXY!101" |< n ("110 13 440 20") #pan (fast "11 2 33 40" $ sine)

xfade 1 $ "sergeXY!1024" |< n (1) #mX 0.5 #mY 0.5 #x "0.1 0.3 0.4 0.9 0.1" #y "0.1 0.9 4 3.0" #k 1 #pan (fast 10 $ sine) #cps 0.5

xfade 4 $ "sergeXY!101" |< n (110) #pan (fast "11 2 33 33 40 40" $ sine)

xfade 3 $ "sergeXY!1101" |< n (110) #pan (fast "11 33 13 414 4104 33" $ sine)

xfade 1 $ "sergeXY!1024" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps 0.5

xfade 3 $ "sergeXY!1101" |< n (run "<110 2 3 1 400>") #pan (fast "11 33 13 414 4104 33" $ sine)

xfade 3 $ "sergeXY!111" |< n (run "<110 2 3 1 400>") #pan (fast "11 33 13 414 4104 33" $ sine)

xfade 2 $ "sergeXY!101" |< n (110) #pan (fast "11 300 401 50" $ sine)

xfade 1 $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps "0.5 0.2 0.1 0.3 0.4"

xfade 1 $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast 10 $ sine) #cps "0.5 0.2 0.1 0.3 0.4"

xfade 1 $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast "10 300 401 04 " $ sine) #cps "0.5 0.2 0.1 0.3 0.4"

d2 $ "sergeXY!101" |< n ("110 33 130") #pan (fast "11 300 401 50" $ sine)

d2 $ "sergeXY!101" |< n (run "110 33 130") #pan (fast "11 300 401 50" $ sine)

histpan 1 12 $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast "10 300 401 04 " $ sine) #cps "0.5 0.2 0.1 0.3 0.4"

xfade 1 $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast "10 300 401 04 " $ sine) #cps "0.5 0.2 0.1 0.3 0.4"

histpan 1 12 $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast "10 300 401 04 " $ sine) #cps "0.5 0.2 0.1 0.3 0.4"

xfade 1 $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast "10 300 401 04 " $ sine) #cps "0.5 0.2 0.1 0.3 0.4"

d1 $ jux (hurry 1.1) $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast "10 300 401 04 " $ sine) #cps "0.5 0.2 0.1 0.3 0.4"

d1 $ jux (hurry 1.1) $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast "10 300 401 04 " $ sine) #cps "0.5 0.2 0.1 0.3 0.4" #rate 0.5 + rand

d1 $ jux (hurry 1.1) $ "sergeXY!124" |< n (run 101) #mX 0.5 #mY 0.5 #x 0.1 #y 0.1 #k 1 #pan (fast "10 300 401 04 " $ sine) #cps "0.5 0.2 0.1 0.3 0.4" #rate (0.5 + rand)

hush

:finish

