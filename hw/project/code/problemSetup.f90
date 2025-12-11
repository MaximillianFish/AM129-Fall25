! This reads an initialization file using functions defined inside of read_initFile.f90,
! and sets any needed parameters as well as the initial conditions. This file is not written for
! you, but feel free to check out the problemSetup.f90 files for projects A and B for inspiration
! if you get stuck.

! read an init file using functions defined inside of read_initFile.f90, 
! and set needed parameters as well as the initial conditions

! Grid Initialization: You need to add code here to allocate the arrays for $x$ and $u$.
! Initial Conditions: Sets the value of u(x, 0) based on the problem:
    ! Diffusion: 0 F everywhere except 100 F at x=1.
    ! Advection: Either a sine wave or the discontinuous "step" function.

module problemSetup
    use utility, only : fp, pi
    use read_initFile
    implicit none

    ! gloabl data
    integer :: N !grid size
    real(fp) :: dx, dt !grid spacing and time step
    real(fp) :: cfl, kappa, tmax
    real(fp) :: a_velocity = 1.0 !advection velocity

    real(fp), allocatable :: u(:) !current solution (n)
    real(fp), allocatable :: u_new(:) !next solution (n+1)
    real(fp), allocatable :: x(:) !coordinate locations

contains

    subroutine initialize(num_grid_points)
        integer, intent(in) :: num_grid_points
        integer :: i
        
        N = num_grid_points
        
        ! read params from init file
        cfl = read_initFileReal("simulation.init", 'cfl')
        kappa = read_initFileReal("simulation.init", 'kappa')
        tmax = read_initFileReal("simulation.init", 'tmax')

        ! allocate arrays with ghost cells (0 to N+1)
        allocate(u(0:N+1), u_new(0:N+1), x(0:N+1))

        ! calculate dx size
        dx = 1.0_fp / real(N, fp) 

        ! initialize grid coordinates
        do i = 0, N+1
        x(i) = (real(i, fp) - 0.5_fp) * dx
        end do

        ! initialize u with 0.0 (or specific ICs)
        u = 0.0_fp
        
        ! Note: will need to add logic here to switch between 
        ! the Diffusion IC (Part 2.1.2) and Advection ICs (Part 2.1.3)
        

        if (kappa == 0.0_fp) then
            ! ADVECTION IC: Sine Wave (for periodic BCs)
            ! u(x, 0) = sin(2*pi*x)
            do i = 1, N
                u(i) = sin(2.0_fp * pi * x(i))
            end do
            print *, "Initialized for ADVECTION (Sine Wave)"
            else
                ! DIFFUSION IC: Spike (0 everywhere except 100 F at x=1)
                u = 0.0_fp
                u(N) = 100.0_fp 
                print *, "Initialized for DIFFUSION (Spike at x=1)"
        end if


  end subroutine initialize


end module problemSetup