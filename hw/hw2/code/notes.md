Arrays are by default 1 indexed. not 0.

* Position array: pos([x,y], [particle 1 or 2], [time])
* sol.dat data configuration ([pos],[mom])
* Distance between two points in space (question 1b):
    * create a vector between them: AB = <A_x-B_x,A_y-B_y>
    * find the norm of the vector: dist = sqrt(AB(1)**2 + AB(2)**2)


* Current thoughts on potential issues, setting all values incorrectly. Need to break into actual vector components

* after first push read through the sol.dat file. Only first line is understandable. Everything else is junk. Has to be with how im creating the position and momentum arrays
* well... I kept changing lines in code. Nothing was changing anything in the sol.dat file... So I deleted everything but the .f90 make and .py files. I re-ran "make -f Makefile.txt" which is how I ran the command since it saved as a txt off your website. Then realized that the sol.dat file is only ever made when the orbits.ex file is RAN. And I haddent been running that file. I just kept running the python file or remaking everything and looking at the sol.dat file. So then I reran it and poof! it worked. I cant say for certain what caused it to work now since i changed a lot and went back and forth on revisions. I belive I wasnt setting all the array values to 0 when creating the array (though the function that makes the sol.dat file says it over write stuff? Thats for the file alone, not the pos and mom arrays themselves though).


* making second particle 10 times more massive
* making 0 momentum system (m1 has -0.01 x velocity). Shape is now circle from particle 2 and stand still from particle 1
* for the third system I wanted to plot the earth and sun. I found the ratio of their masses to be 333060 to 1. So Mass 2 will be 0.01 and mass 0.001 will be 333.0. But that alone just created a werid slope that didnt replicate the earths orbit around the sun in the slightest. This is becasue my momentums were still wrong. The earth has a tangential velocity around the sun at 107,208 km/h. We can scale this down by 1000 like we did with the masses to conserve momentum. That gives us a speed of 107.208. This again just gave me a diagonal line that looked like it didnt mean anything. I forgot to account for the earths distance to the sun! Which is 149,000,000 kilometers. Scale that down by 1000 to match the others. we get 149,000

REALIZING THAT SCALING BY 1000 ISNT WORKING SINCE BEFORE IT WASNT JUST SCALED BY 1000. IT WAS COMPARED AGAINST THE SUN. NEED TO RESTART THIS PART!!