! This checks if the diffusion equation has reached steady state

module computeError
    use utility, only : fp
    implicit none

    private
    public :: check_steady_state

contains

    function check_steady_state(u, u_prev, N, dt) result(is_steady)
        real(fp), intent(in) :: u(0:N+1)
        real(fp), intent(in) :: u_prev(0:N+1)
        real(fp), intent(in) :: dt
        integer, intent(in) :: N
        logical :: is_steady

        real(fp) :: sum_diff, l1_norm
        real(fp), parameter :: epsilon = 1.0e-6_fp
        integer :: i

        sum_diff = 0.0

        ! Sum absolute differences over interior points
        do i = 1, N
            sum_diff = sum_diff + abs(u(i) - u_prev(i))
        end do

        ! equation 2.5: (1 / (N * dt)) * sum(|u - u_prev|)
        l1_norm = sum_diff / (real(N, fp) * dt)

        if (l1_norm < epsilon) then
            is_steady = .true.
            print *, "Steady state reached! L1 Norm: ", l1_norm
        else
            is_steady = .false.
        end if

    end function check_steady_state

end module computeError