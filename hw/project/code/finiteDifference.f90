! This holds and updates the solution respecting the grid and boundary condition modules.
! Computation

! Role: Holds the numerical schemes and boundary updates.
! What goes inside:
    ! Ghost Cell Routine: A subroutine that fills the "ghost cells" ($u_0$ and $u_{N+1}$) based on boundary conditions (Dirichlet for diffusion 2, Periodic for advection 3).
    ! Diffusion Updater: A subroutine implementing the explicit diffusion equation (1.30 for now)
    ! Avection Updaters: Subroutines for the three required schemes:
        ! Upwind Scheme (Eq 1.30).
        ! Centered Scheme (Eq 1.32).
        ! Lax-Wendroff Scheme (Eq 1.35).


module finiteDifference
  use utility, only : fp
  use problemSetup, only : N, dx, dt, kappa, a_velocity
  implicit none

contains

  ! diffusion solver (equation 1.22 / 2.3)
  subroutine update_diffusion(u, u_new)
    real(fp), intent(in) :: u(0:N+1)
    real(fp), intent(out) :: u_new(0:N+1)
    real(fp) :: alpha
    integer :: i


    alpha = (kappa * dt) / (dx**2)

    do i = 1, N
       u_new(i) = u(i) + alpha * (u(i+1) - 2.0*u(i) + u(i-1)) !this is equation 1.22 which is also eqt 2.3
       !init conditions for this are listed at 2.4, they are u_0(x) = 0 for everything except 100 when x=1 
    end do
  end subroutine update_diffusion



    ! advection: Upwind Scheme (equation 1.30)
    subroutine update_advection_upwind(u, u_new)
        real(fp), intent(in) :: u(0:N+1)
        real(fp), intent(out) :: u_new(0:N+1)
        integer :: i
        real(fp) :: courant

        courant = (a_velocity * dt) / dx 

        do i = 1, N
        !forward time backward space
        u_new(i) = u(i) - courant * (u(i) - u(i-1)) !this is equation 1.30
        end do
    end subroutine update_advection_upwind


    ! advection: Centered (equation 1.32)
    subroutine update_advection_backward(u, u_new)
        real(fp), intent(in) :: u(0:N+1)
        real(fp), intent(out) :: u_new(0:N+1)
        integer :: i
        real(fp) :: courant

        ! Cr = a * dt / dx
        courant = (a_velocity * dt) / dx

        do i = 1, N
        ! FTFS (Forward Time, Forward Space)
        ! Spatial derivative approximated by (u(i+1) - u(i)) / dx
        u_new(i) = u(i) - courant * (u(i+1) - u(i))
        end do
    end subroutine update_advection_backward






  ! apply boundary conditions
  subroutine apply_BCs(u, is_periodic)
    real(fp), intent(inout) :: u(0:N+1)
    logical, intent(in) :: is_periodic

    if (is_periodic) then
       ! periodic (for advection situations)
       u(0) = u(N) !left ghost wraps to Right interior
       u(N+1) = u(1) !right ghost wraps to Left interior
    else
       ! dirichlet (for diffusion. 0 at left, 100 at right)
       u(0) = 0.0
       u(N+1) = 100.0
    end if
  end subroutine apply_BCs

end module finiteDifference