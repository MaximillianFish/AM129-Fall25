FC = gfortran
FFLAGS = -Wall -Wextra -ffree-line-length-none -fPIC -g -fcheck=all -fbacktrace
LFLAGS = 

OBJ = utility.o readInitFile.o timestep.o orbits.o

orbits.ex: $(OBJ)
	$(FC) -o $@ $^ $(LFLAGS) $(FFLAGS)

%.o: %.f90
	$(FC) -c -o $@ $< $(FFLAGS)

.PHONY: clean

.PHONY: tidy

clean:
	rm -f *.ex *.o *.mod

tidy:
	rm -f *.o *.mod
