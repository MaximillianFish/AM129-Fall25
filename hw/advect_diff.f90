!main driver routine that calls the routines from other files
!essentilly just putting everything together

!main driver routine that calls the routines from other files
!essentilly just putting everything together


!main driver routine that calls the routines from other files
!essentilly just putting everything together

program advect_diff
    use utility
    use problemSetup
    use finiteDifference
    use computeError
    use output
    implicit none
    
    ! --- Run N=32 Diffusion Case ---
    call run_diffusion_case(N=32, problem_name='DIFFUSION')
    
    ! --- Run N=128 Diffusion Case ---
    call run_diffusion_case(N=128, problem_name='DIFFUSION')

    ! NOTE: You will need to add subroutines for Advection and Splitting cases here
    
    ! Final cleanup for any residual module data (optional, but good practice)
    call cleanup() 

contains

    subroutine run_diffusion_case(N, problem_name)
        integer, intent(in) :: N
        character(len=*), intent(in) :: problem_name
        
        ! Internal driver variables
        real(fp) :: t, t_next_output, t_output_step
        logical :: steady
        character(len=10) :: time_string 
        
        ! --- 1. SETUP ---
        call initialize(N) ! ALLOCATION happens here
        
        t = 0.0_fp
        steady = .false.
        
        ! Output steps are at t/tmax = 0, 0.2, 0.4, 0.6, 0.8, 1.0 (5 steps)
        t_output_step = tmax / 5.0_fp 
        t_next_output = t_output_step

        ! Initial Output (t=0)
        call output_solution(u, t, tmax, problem_name, '0.0') 

        ! --- 2. TIME-STEPPING LOOP ---
        do while (.not. steady .and. t < tmax) 

            ! A. Apply Boundary Conditions
            call apply_dirichlet_BCs(u) 

            ! B. Store current u before solving for u_next (needed for steady-state check)
            u_prev = u

            ! C. Solve (Advance solution)
            call diffusion_solver(u, u_next)

            ! D. Advance Time and Swap Solutions
            t = t + dt
            u = u_next 

            ! E. Check for Steady State (Diffusion only)
            if (t > 0.0_fp) then
                steady = check_steady_state(u, u_prev, N, dt) 
                if (steady) then
                    print *, "Steady state reached at t = ", t
                end if
            end if

            ! F. Output Data (at specified fractions of tmax)
            if (t >= t_next_output .and. t_next_output <= tmax + dt) then
                write(time_string, '(F4.2)') t_next_output/tmax 
                call output_solution(u, t, tmax, problem_name, trim(adjustl(time_string)))
                t_next_output = t_next_output + t_output_step 
            end if
        
        end do

        ! --- 3. FINAL OUTPUT ---
        write(time_string, '(F4.2)') t/tmax 
        call output_solution(u, t, tmax, problem_name, trim(adjustl(time_string)) // '_final')
        
        
        ! ************************************************************
        ! THE CRITICAL FIX: DEALLOCATE before returning control
        ! ************************************************************
        call cleanup()
        
    end subroutine run_diffusion_case

end program advect_diff