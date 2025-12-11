!main driver routine that calls the routines from other files
!essentilly just putting everything together


program advect_diff
    use utility
    use problemSetup
    use finiteDifference
    use computeError
    use output
    implicit none


    !logical :: steady

    !setup
    call initialize(32) !using 32 cells to start with

    !print *, "U is: ", u
    ! !call upwind
    call advection_solver_UPWIND(u,u_next)
    ! print *, "U now is: ", u


end program advect_diff