! reads from the init file
! sets needed params and initial conditions


module problemSetup
    use utility
    use read_initFile
    implicit none


    !global data
    integer :: N !amount of pieces the rod has
    real(fp) :: dx !space between pieces
    real(fp) :: dt !size of each step of time
    real(fp) :: cfl !cfl is #############################################
    real(fp) :: kappa !constant diffusion coefficien, kappa<0
    real(fp) :: tmax !final time until system is steady
    real(fp) :: adv_vel = 1.0 !advection velocity. Its constant
    integer :: smoothOrDiscontinuousForKappaEq0 !user picks which IC they want for advection situation. 0 for smooth, 1 for disconinuous

    real(fp), allocatable :: u(:) !u(pos). Current solution (heat graph per location)
    real(fp), allocatable :: u_prev(:) !previous solution, needed for steady state check
    real(fp), allocatable :: u_next(:) !next solution (what the heat graph per location will be)
    real(fp), allocatable :: x(:) !cord location x(time)

contains

subroutine initialize(num_rod_pieces)
    integer, intent(in) :: num_rod_pieces
    integer :: i !used in do loop later

    N = num_rod_pieces

    ! read params from init file
    cfl = read_initFileReal("simulation.init", 'cfl')
    kappa = read_initFileReal("simulation.init", 'kappa')
    tmax = read_initFileReal("simulation.init", 'tmax')
    smoothOrDiscontinuousForKappaEq0 = read_initFileInt("simulation.init", 'smoothOrDiscontinuousForKappaEq0')

    !allocate arrays
    allocate(u(0:N+1)) !u is now a rod that has boundries 0 and N+1. Assume len=1 for dx part
    allocate(u_next(0:N+1)) !same as u, will just be used differently
    allocate(x(0:N+1)) !all center locations of pieces

    !set size of chunks
    dx = 1.0/(N*1.0) !u is a rod of length 1 for simplicity
    



!###############################################



    !impose chunks onto x(pos) array. This is the center points. Break points are 0.5*dx to the left or right
    do i = 0, N+1
        x(i) = ((i*1.0)+(0.5*dx))
    end do


    !impose chunks onto x(pos) array. This is the center points. 
    !corrected: x(i) is center of cell i. x(1)=0.5*dx, x(N)=(N-0.5)*dx
    do i = 1, N
        x(i) = (i*1.0 - 0.5_fp)*dx
    end do
    !set ghost cell cords
    x(0) = -0.5_fp * dx
    x(N+1) = (N + 0.5_fp) * dx


!################################################# Which to go with????




    !deal with CFL conditions
    if(kappa == 0.0) then !advection situation. IC's described in equation 2.8
        dt = cfl*dx/abs(adv_vel)
        !check for type of condition user requests
        if(smoothOrDiscontinuousForKappaEq0==0) then !smooth condition, sin wave
            do i=1, N
                u(i) = sin(2.0*pi*x(i))
            end do
        else if (smoothOrDiscontinuousForKappaEq0==1) then !discontinuous condtion, piece wise
            do i=1, N
                if((i*1.0)<(N/3.0) .or. (i*1.0)>(2.0*N/3.0)) then
                    u(i) = -1
                else
                    u(i) = 1
                end if
            end do
        else
            print *, "Invalid input for smoothOrDiscontinuousForKappaEq0 in the init file. Must be 0 or 1"
        end if
        !impose boundry conditions. Found at equations 2.9 and 2.10
        u(0) = u(N)
        u(N+1) = u(1)
    end if

!########################################################################################################################################################
    if(kappa > 0.0) then !diffusion case. IC's described at equation 1.38
        dt = (cfl*(dx**2)) / (kappa*2.0)
        do i=1,N
            if(i<(N/2.0)) then
                u(i) = 1 !first half of the rod is 1
            end if
!##################################################################. What are the actual initial conditions. Bounds and IC conflict################################################################
            if(i>(N/2.0)) then
                u(i) = -1 !second half of the rod is -1
            end if
        end do
        !impose boundry conditions. Found at equations 2.4
        u(:) = 0.0
        u(N+1) = 100.0
    end if !###############################################################################################################################

    if(kappa < 0.0) then !user input invalid number
        print *, "ERROR: Invlaid kappa value inside init file. Your value of: ", kappa, "is too low"
    end if

    u_next = u

    end subroutine initialize

    subroutine cleanup()
        if (allocated(u)) deallocate(u)
        if (allocated(u_next)) deallocate(u_next)
        if (allocated(u_prev)) deallocate(u_prev)
        if (allocated(x)) deallocate(x)
    end subroutine cleanup

end module problemSetup

