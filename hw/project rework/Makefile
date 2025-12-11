FC = gfortran
FFLAGS = -Wall -Wextra -ffree-line-length-none -fPIC -g -fcheck=all -fbacktrace
LFLAGS = 

EXE = Advect.ex

OBJ = utility.o read_initFile.o problemSetup.o finiteDifference.o \
      computeError.o output.o advect_diff.o


all: $(EXE)

# Link the executable
$(EXE): $(OBJ)
	$(FC) $(FFLAGS) $(LFLAGS) $^ -o $@ 

# Generic rule to compile .f90 to .o
%.o: %.f90
	$(FC) -c $(FFLAGS) $< -o $@

#dependency chain since i have been getting issues saying something isnt there when it just wasnt made yet
read_initFile.o: utility.o
problemSetup.o: utility.o read_initFile.o
finiteDifference.o: utility.o problemSetup.o
computeError.o: utility.o problemSetup.o
output.o: utility.o problemSetup.o
advect_diff.o: utility.o problemSetup.o finiteDifference.o computeError.o output.o


.PHONY: clean run

run: $(EXE)
	./$(EXE)

clean:
	rm -f $(EXE) *.o *.mod *.dat
