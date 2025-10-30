Alocatable memory:

* normally we have set the size of arrays at declaration. its been explicit. 
  * ex. real (fp) :: array(sizex,sizey) where sizex and y are preset integer vales
* instead we use the "allocatable" keyword to say that this array size will be set later
  * ex. real (fp), allocatable :: array2(: , :) now we have an array2 that has rank 2 but unknown size
  * next we need to allocate the memory to use for the array
	* allocate(array2(5,6))   - now we have said that the array is rank 2, size 30 or shape 5x6
	* after we are done with the array we need to deallocate the memory. Stops memory leaks.
	* deallocate(array2)    - we dont need to deallocate array(5,6), it already knows the memory that array2 takes up. It lets it all go
* so far that is the exact same as setting it at declaration. now we make it really dynamic
  * if reading array size from a separte input file, and that file gets changed. Then when the code is run it reads from that input file, sees new numbers, and sets the array to that size. No recompiliation needed. Just changing the input file.
* allocating 


*QUESTION!!!:
	*How to set a dynamic rank?
