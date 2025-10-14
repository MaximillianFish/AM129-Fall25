* Segmentation fault: something wrong with code only.

<h4>*  Arrays</h4>
  * Rank 1 arrays are vectors
  * Rank 2 arrays are matrices
  * Fortran holds arrays in coloumn major form. So it holds memory with the coloumn held still as long as possible while going through the rows 
  *

<h4>* Formated print</h4>
  * say print 20, ... then the target format must start with 20 as well. Its a label

<h4>* Modules</h4>
  * Modules are a way to package groups of functions, subroutines, and data that all serve a common purpose.
  * Compliling multiple files together (so the main can see subroutines from module file):
    1. compile mod file with -c flag. This produces a name.mod file
    2. compile the main using -c flag 
    3. link them into one object file using -o flag, nameYouWant.ex, main.o subFile.o
    * go in that order. Compiling main then module doesn't work
    * (after -o say executible file name. can put at start or end)
  * Preventing overwrite of variables in the mod via actions in the main:
    * Dont use the save attribute when declaring the taken variable from the mod file
    * use the private key word at start of code (where implicit none goes)
    * public overwrites private if using it inside of declaring a variable
    * 


<h4><strong>* Make Files</strong></h4>
    * 
