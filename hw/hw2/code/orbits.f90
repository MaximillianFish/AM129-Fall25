! File: Orbits.f90
! Author: Ian May

program orbits

  use utility, only: fp
  use timestep, only: take_step

  implicit none
  
  integer, parameter :: nSteps = 10000  ! Number of time steps to use
  integer :: nT                        ! Loop variable for time updates
  !!! Step 1

  ! Give all particles initial mass, position, and momentum
  real (fp) :: tFinal, dt
  real (fp) :: mass(2)

  real(fp), allocatable, dimension(:,:,:) :: pos, mom
  allocate(pos(2,2,nSteps), mom(2,2,nSteps))
  pos = 0.0_fp
  mom = 0.0_fp


  !real (fp), dimension(2, 2,nSteps+1) :: pos , mom
  !real (fp), dimension(2,2,nSteps) :: pos, mom
  ! allocate(pos(2, 2, nSteps), mom(2, 2, nSteps))
   !googled about variable array sizes, said i need to declare them at runtime
  !old code from trying to make it work


  !tFinal = 50
   tFinal = 3.156e7_fp*100.0_fp !one year in seconds
  dt = tFinal/nSteps;

  call set_ics()

  ! Fill rest of the array by integrating in time
  do nT=1,nSteps-1
    call take_step(dt,mass,pos(:,:,nT),mom(:,:,nT),pos(:,:,nT + 1),mom(:,:,nT + 1))
  end do

  ! Write the arrays to a file for plotting
  call write_data()

contains

  subroutine set_ics()
    implicit none
    !!! Step 2
    ! Set particle masses
    real (fp) :: earthMass, sunMass, earthDistance, earthSpeed


    earthMass = 5.97219e24_fp !km
    sunMass   = 1.9891e30_fp !km
    earthDistance = 1.496e11_fp !m
    earthSpeed = 2.978e4_fp !m/s
    tFinal = 3.156e7_fp !one year in seconds

     mass = (/sunMass,earthMass/)
    ! mass = (/1.0_fp,0.01_fp/)

    

    
    ! First particle position and momentum
    pos(:,1,1) = (/0.0_fp,0.0_fp/)
    mom(:,1,1) = mass(1)*(/0.0_fp,0.0_fp/)



    
    ! Second particle position and momentum
    pos(:,2,1) = (/0.0_fp,earthDistance/)
    mom(:,2,1) = mass(2)*(/earthSpeed,0.0_fp/)
    ! pos(:,2,1) = (/0.0_fp,-1.0_fp/)
    ! mom(:,2,1) = mass(2)*(/1.0_fp,0.0_fp/)

    
  end subroutine set_ics

  subroutine write_data()
    implicit none
    open(20,file = "sol.dat",status = "replace")
    do nT=1,nSteps
      write(20,*) pos(:,:,nT),mom(:,:,nT)
    end do
    close(20)
  end subroutine write_data

end program orbits
