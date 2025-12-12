!main driver routine that calls the routines from other files
!essentilly just putting everything together

program advect_diff
    use utility
    use problemSetup
    use finiteDifference
    use computeError
    use output
    implicit none

!###############################################################################################################
  !                             uncomment out what system you want to run. 
  !                    You will need to uncomment out the same thing out in the python file at the bottom.
  !     You will also need to set kappa in the init file to be zero for advection situations and non zero for diffusion
!###############################################################################################################

        ! call run_diffusion_case(N=32, problem_name='DIFFUSION')
        ! call run_advection_case(N=32,problem_name='ADVECTION_UPWIND', scheme_type=1)
        ! call run_advection_case(N=32,problem_name='ADVECTION_CENTERED', scheme_type=2)
        call run_advection_case(N=32,problem_name='ADVECTION_LAX_WENDROF', scheme_type=3)



    call cleanup()

contains

    subroutine run_diffusion_case(N, problem_name)
        integer, intent(in) :: N
        character(len=*), intent(in) :: problem_name

        logical :: steady !for steady state-ness
        real(fp) :: t !current time
        real(fp) :: t_output_step !time of when to graph
        real(fp) :: t_next_output !time of the next output
        character(len=10) :: time_string !time in string form for writing


        call initialize(N) !rod now has chunks, dt, and initial bounds

        steady = .false.
        t = 0.0
        !output to graph at t/tmax = 0, 0.2, 0.4, 0.6, 0.8, 1.0 (5 steps)
        t_output_step = tmax / 20.0
        t_next_output = t_output_step

        !output starts at t=0
        call output_solution(u,t,tmax,problem_name,'0.00')

        !time step loop
        do while (.not. steady .and. t < tmax + 1.0e-12_fp)
            !apply boundary conditions to fix ends. as required for diffusion case
            call apply_dirichlet_BCs(u) 

            !store current u before solving for u_next (needed for steady-state check)
            u_prev = u

            !solve (advance the solution along)
            call diffusion_solver(u, u_next)

            !advance time and set u to new u value
            t = t + dt
            u = u_next 

            !check for steady state (diffusion only)
            steady = check_steady_state(u, u_prev, N, dt)
            if (steady .eqv. .true.) then
                print *, "steady value: ", steady, ". At time: ", t
            end if

            !output data (at specified fractions of tmax)
            if (t >= t_next_output .and. t_next_output <= tmax + dt) then
                write(time_string, '(F4.2)') t_next_output/tmax 
                call output_solution(u, t, tmax, problem_name, trim(adjustl(time_string)))
                t_next_output = t_next_output + t_output_step 
            end if
        
        end do
    end subroutine run_diffusion_case



    subroutine run_advection_case(N, problem_name, scheme_type)
        integer, intent(in) :: N
        character(len=*), intent(in) :: problem_name
        integer, intent(in) :: scheme_type !1=UPWIND, 2=CENTERED, 3=LAX-WENDROFF

        real(fp) :: t !current time

        call initialize(N) !gets kappa=0, set dt and IC (sin or step)

        t = 0.00
        !run until Tmax, no steady-state check needed

        !output starts at t=0
        call output_solution(u, t, tmax, problem_name, '0.00')

        !time step loop. until Tmax is reached
        do while (t < tmax) 
            !periodic boundary conditions (required for advection)
            call apply_periodic_BCs(u) 

            !solve
            select case (scheme_type)
            case (1)
                call advection_solver_UPWIND(u, u_next)
            case (2)
                call advection_solver_CENTERED(u, u_next)
            case (3)
                call advection_solver_LAX_WENDROFF(u, u_next)
            end select

            !advance time and set u to new u value
            t = t + dt
            u = u_next 

            !no steady state check needed for pure advection

        end do
        !plot final solution. This is after one full 'rotation' like sean talked to me about durring office hours
        call output_solution(u, t, tmax, problem_name, '1.00')
    end subroutine run_advection_case




    
end program advect_diff
