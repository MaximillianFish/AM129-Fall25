! This is going to be your main driver routine which calls the appropriate
! routines from the remaining files.
! Main driver putting everything together

! Role: Orchestrates the simulation. It connects all the other modules.

! What goes inside:
    ! Variable Declarations: Arrays for the solution $u$ (current time) and $u_{new}$ (next time), and the coordinate grid $x$.
    ! Time Loop: A do while loop that runs from $t=0$ to $t_{max}$.
    ! Step Calculation: Calculates $\Delta t$ satisfying the CFL conditions for stability1.
    ! Orchestration calls:
        ! Call problemSetup once at the start to initialize data.
        ! Call boundary condition routines (often inside finiteDifference).
        ! Call the update routines in finiteDifference to get $u_{new}$.
        ! Call computeError (for diffusion problems) to check for steady state.
        ! Call output to save data to disk at specific time intervals.


program advect_diff
    use utility, only : fp, maxStrLen
    use problemSetup     
    use finiteDifference 
    use computeError  
    use output        
    implicit none

    real(fp) :: time, time_last_write, stability_parameter
    integer :: step, write_count 
    logical :: steady
    character(len=maxStrLen) :: filename

    ! setup
    call initialize(32) !start with N=32 as per instructions (this is number of cells the rod is broken up into)

    ! calculate dt based on stability (CFL)
    ! for diffusion: dt <= C * dx^2 / (2*kappa). This is equation 1.23
    ! for advection: dt <= C * dx / a. This is equation 1.19
    ! if (kappa > 0.0) then
    !     dt = cfl * (dx**2) / (2.0 * kappa)
    ! else
    !     dt = cfl * dx / abs(a_velocity)
    ! end if

    if (kappa > 0.0_fp) then
        ! DIFFUSION CASE: calculate dt and check stability
        
        ! calculate dt using the specified CFL condition
        dt = cfl * (dx**2) / (2.0_fp * kappa)
        
        ! calculate the actual stability parameter
        stability_parameter = (kappa * dt) / (dx**2)
        
        print *,"Simulation Mode: Diffusion"
        print *,"stability_parameter: ", stability_parameter, " (Limit: 0.5)"
        
        ! see if the limit is exceeded (0.5 is the limit for the explicit scheme)
        if (stability_parameter > 0.5_fp * (1.0_fp + 1.0e-9_fp)) then
            print *,"****************************************************************"
            print *,"WARNING: Diffusion stability limit (Fo > 0.5) exceeded!"
            print *,"Increase N, decrease kappa, or decrease CFL."
            print *,"****************************************************************"
        end if


        else
        ! --- ADVECTION CASE: Calculate dt and Check Stability (Courant Number) ---
        
        ! Calculate dt using the specified CFL condition (CFL is often named Cr for advection)
        dt = cfl * dx / abs(a_velocity)
        
        ! Calculate the actual stability parameter (Courant number, Cr)
        stability_parameter = (abs(a_velocity) * dt) / dx
        
        print *,"Simulation Mode: Advection"
        print *,"Courant Number (Cr):", stability_parameter, " (Limit:", cfl, ")"

        ! Check if the limit is exceeded (limit is often 1.0 for this scheme, 
        ! but we use the input cfl value)
        if (stability_parameter > cfl * (1.0_fp + 1.0e-9_fp)) then
            print *,"****************************************************************"
            print *,"WARNING: Advection CFL limit (Cr > ", cfl, ") exceeded!"
            print *,"Increase N, decrease a_velocity, or decrease CFL."
            print *,"****************************************************************"
        end if
    end if



    time = 0.0_fp
    step = 0
    write_count = 0
    time_last_write = 0.0_fp

    ! time Loop
    do while (time < tmax)
        
        ! apply boundary conditions to CURRENT solution (fill ghost cells)
        ! Pass .true. for periodic (advection), and .false. for diffusion
        call apply_BCs(u, (kappa == 0.0_fp)) !this gives true if advection situation and false otherwise. So diffusion

        ! update interior cells
        if (kappa > 0.0_fp) then
            call update_diffusion(u, u_new)
        else
            call update_advection_upwind(u, u_new) 
            ! ###################################################################################
            ! Later will add switch cases for Lax-Wendroff, etc.
            ! ###################################################################################
        end if



        ! check for steady state (only for diffusion)
        if (kappa > 0.0_fp) then
            steady = check_steady_state(u_new, u, N, dt)
            if (steady) then
                print *, "Converged at time: ", time
                call write_sol("output_final.dat", x, u_new, N)
                exit !ends fully since it is in a steady state
            end if
        end if

!################################################################################
        !add steady state check for advection
!################################################################################



        ! update time and swap the current and past arrays
        time = time + dt
        step = step + 1
        u = u_new

        
        ! output (e.g., every 10 steps)
        if (mod(step, 50) == 0) then
            write(filename, '(A,I4.4,A)') "output_", step, ".dat"
            call write_sol(filename, x, u, N)
            print *, "Step:", step, "Time:", time, "Max U:", maxval(u)
            ! ###################################################################################
            !call output routine here
            ! ###################################################################################
        end if

    end do

    call write_sol("output_final.dat", x, u, N)
    print *, "Simulation Complete."

end program advect_diff
