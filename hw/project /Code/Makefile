FC = gfortran
FFLAGS = -Wall -Wextra -ffree-line-length-none -fPIC -g -fcheck=all -fbacktrace
LFLAGS = 

EXE = Advect.ex

OBJ = utility.o read_initFile.o problemSetup.o finiteDifference.o \
      computeError.o output.o advect_diff.o


all: $(EXE)

$(EXE): $(OBJ)
	$(FC) -o $@ $^ $(LFLAGS) $(FFLAGS)


%.o: %.f90
	$(FC) -c -o $@ $< $(FFLAGS)

# had some issues with dependencies so i looked up how to make it compile certain items before others. 
# that is what all of this is
read_initFile.o: utility.o
problemSetup.o: utility.o read_initFile.o
finiteDifference.o: utility.o problemSetup.o
computeError.o: utility.o problemSetup.o
output.o: utility.o problemSetup.o
advect_diff.o: utility.o problemSetup.o finiteDifference.o computeError.o output.o

.PHONY: clean run

#while googling found this too, so i can just type 'make run' and it makes and runs it at one time
run: $(EXE)
	@mkdir -p data
	./$(EXE)

clean:
	rm -f $(EXE) *.o *.mod *.dat
	rm -rf data
	rm -f *.png
