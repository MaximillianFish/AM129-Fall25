! File: Orbits.f90
! Author: Ian May and Sean Riedel

program orbits
    
    use utility, only: fp, maxStrLen
    use timestep, only: take_step
    use readInitFile, only: readInitFile_int, readInitFile_real, readInitFile_char
    
    implicit none
    
    character(len=maxStrLen) :: paramfile
    integer :: nSteps                    ! Number of time steps to use
    integer :: nT                        ! Loop variable for time updates
    integer :: nDim                      ! number of spatial dimensions of simulation
    integer, parameter :: nParticles = 2 ! number of spatial dimensions of simulation
    real (fp) :: tFinal, dt
    real (fp) :: mass(2)
    !!-- step 1 --!! declare the allocatable arrays
    real (fp), allocatable :: pos(:,:,:) , mom(:,:,:)
    
    
    call get_input_file()
    
    ! read in values from parameter file
    tFinal = readInitFile_real(paramfile, 'tFinal')
    nSteps = readInitFile_int(paramfile, 'nSteps')
    nDim = readInitFile_int(paramfile, 'nDim')
    
    ! set dt
    dt = tFinal/nSteps
    
    !!-- step 2 --!! allocate space in memory for the arrays
    allocate(pos(nDim,2,nSteps))
    allocate(mom(nDim,2,nSteps))
    
    ! Give all particles initial mass, position, and momentum
    call set_ics()
    
    ! Fill rest of the array by integrating in time
    do nT=1,nSteps-1
        call take_step(dt,mass,pos(:,:,nT),mom(:,:,nT),pos(:,:,nT + 1),mom(:,:,nT + 1), nDim)
    end do
    
    ! Write the arrays to a file for plotting
    call write_data()
    
    !!-- step 3 --!! deallocate all data
    deallocate(pos)
    deallocate(mom)
    
contains
    
    subroutine set_ics()
        implicit none
        
        ! Set particle masses
        mass(1) = readInitFile_real(paramfile, 'mass1')
        mass(2) = readInitFile_real(paramfile, 'mass2')
        
        ! First particle position and momentum
        pos(1,1,1) = readInitFile_real(paramfile, 'x_position_1_initial')
        pos(2,1,1) = readInitFile_real(paramfile, 'y_position_1_initial')
        mom(1,1,1) = mass(1)*readInitFile_real(paramfile, 'x_velocity_1_initial')
        mom(2,1,1) = mass(1)*readInitFile_real(paramfile, 'y_velocity_1_initial')
        if (nDim>2) then
            pos(3,1,1) = readInitFile_real(paramfile, 'z_position_1_initial')
            mom(3,1,1) = mass(1)*readInitFile_real(paramfile, 'z_velocity_1_initial')
        end if
        
        ! Second particle position and momentum
        pos(1,2,1) = readInitFile_real(paramfile, 'x_position_2_initial')
        pos(2,2,1) = readInitFile_real(paramfile, 'y_position_2_initial')
        mom(1,2,1) = mass(2)*readInitFile_real(paramfile, 'x_velocity_2_initial')
        mom(2,2,1) = mass(2)*readInitFile_real(paramfile, 'y_velocity_2_initial')
        if (nDim>2) then
            pos(3,2,1) = readInitFile_real(paramfile, 'z_position_2_initial')
            mom(3,2,1) = mass(2)*readInitFile_real(paramfile, 'z_velocity_2_initial')
        end if
        
    end subroutine set_ics
    
    subroutine write_data()
        implicit none
        character(len=maxStrLen) :: run_name, data_file
        run_name = readInitFile_char(paramfile, 'run_name')
        data_file = "data/"//trim(run_name)//".dat"
        open(20,file = trim(data_file), status = "replace")
        !!-- Add a line here to write the masses to a data file --!!
        write(20,*) mass(1), mass(2)
        do nT=1,nSteps
            !! !! !! THIS IS THE LINE WHERE THE DATA IS ACTUALLY WRITTEN FOR EACH TIME STEP
            write(20,*) pos(:,:,nT), mom(:,:,nT), nt
        end do
        close(20)
        write(*,*) ""
        write(*,*) "=============================================================="
        write(*,*) "Simulation complete and data succesfully written to"
        write(*,*) trim(data_file)
        write(*,*) "=============================================================="
    end subroutine write_data
    
    subroutine get_input_file()
        implicit none
        
        ! get name of parameter file
        call GET_COMMAND_ARGUMENT(1,paramfile)
        ! check to see if a parameter file was passed to the program
        if (len_trim(paramfile)==0) then
            write(*,*) "=============================================================="
            write(*,*) "No parameter file specified."
            write(*,*) "Please specify a parameter file, e.g., ./orbits.ex myfile.init"
            write(*,*) "=============================================================="
            stop
        end if
        write(*,*) "=============================================================="
        write(*,*) "Reading input parameters from ", trim(paramfile)
        write(*,*) "=============================================================="
    end subroutine get_input_file
    
end program orbits
