!This is the computation part

! Role: Holds the numerical schemes and boundary updates.
! What goes inside:
    ! Ghost Cell Routine: A subroutine that fills the "ghost cells" ($u_0$ and $u_{N+1}$) based on boundary conditions (Dirichlet for diffusion 2, Periodic for advection 3).
    ! Diffusion Updater: A subroutine implementing the explicit diffusion equation (1.30 for now)
    ! Avection Updaters: Subroutines for the three required schemes:
        ! Upwind Scheme (Eq 1.30).
        ! Centered Scheme (Eq 1.32).
        ! Lax-Wendroff Scheme (Eq 1.35).


module finiteDifference
    use utility
    use problemSetup
    implicit none

contains

        !ghost cell routine for Dirichlet BCs (diffusion)
        !boundary conditions: u(0) = 0 and u(N+1) = 100
        subroutine apply_dirichlet_BCs(u)
            real(fp), intent(inout) :: u(0:N+1)
            u(0) = 0.0 !set left ghost cell (u_0)
            u(N+1) = 100.0 !set right ghost cell (u_{N+1})
        end subroutine apply_dirichlet_BCs

        !ghost cell routine for periodic BCs (advection)
        !boundary conditions: u(0) = u(N) and u(N+1) = u(1)
        subroutine apply_periodic_BCs(u)
            real(fp), intent(inout) :: u(0:N+1)
            u(0) = u(N) !set left ghost cell (u_0) equal to the right domain cell (u_N)
            u(N+1) = u(1) !set right ghost cell (u_{N+1}) equal to the first domain cell (u_1)
        end subroutine apply_periodic_BCs



    subroutine diffusion_solver(u, u_new) !using equation 2.3.
        !##############################################################################
        ! SHOULD I USE ONE OF THE 1.30's?? HOW?
        !##############################################################################
        real(fp), intent(in) :: u(0:N+1) !current heat at time, known
        real(fp), intent(out) :: u_new(0:N+1) !future heat at time+1, what we solve for
        integer :: i !used for do loops

        do i=1,N
            u_new(i) = u(i) + kappa*dt*(u(i+1)-2.0*u(i)+u(i-1))/(dx**2) !this is equation 2.3
        end do
    end subroutine diffusion_solver


    subroutine advection_solver_UPWIND(u, u_new) !using equation 1.30
        real(fp), intent(in) :: u(0:N+1) !future heat at time+1, what we solve for
        real(fp), intent(out) :: u_new(0:N+1) !current heat at time, known
        integer :: i !used for do loops

        do i=1,N
            u_new(i) = u(i) - adv_vel*dt*(u(i)-u(i-1))/dx !this is equation 1.30
        end do
    end subroutine advection_solver_UPWIND


    subroutine advection_solver_CENTERED(u, u_new) !using equation 1.32
        real(fp), intent(in) :: u(0:N+1) !future heat at time+1, what we solve for
        real(fp), intent(out) :: u_new(0:N+1) !current heat at time, known
        integer :: i !used for do loops

        do i=1,N
            u_new(i) = u(i) - adv_vel*dt*(u(i+1)-u(i-1))/(2.0*dx) !this is equation 1.32
        end do
    end subroutine advection_solver_CENTERED


    subroutine advection_solver_LAX_WENDROF(u, u_new) !using equation 1.35
        real(fp), intent(in) :: u(0:N+1) !future heat at time+1, what we solve for
        real(fp), intent(out) :: u_new(0:N+1) !current heat at time, known
        integer :: i !used for do loops

        do i=1,N
            u_new(i) = u(i) - adv_vel*dt*(u(i+1)-u(i-1))/(2.0*dx) + &
            (1.0/2.0)*((adv_vel*dt/dx)**2)*(u(i+1)-2.0*u(i)+u(i-1)) !this is equation 1.35
        end do
    end subroutine advection_solver_LAX_WENDROF






end module finiteDifference