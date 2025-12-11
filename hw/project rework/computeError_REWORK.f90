! This checks if the diffusion equation has reached steady state

!a system is in a steady state when the l1 norm is less than epsilon

module computeError
    use utility
    implicit none

    public :: check_steady_state

contains
    function check_steady_state(u, u_prev, N, dt) result(is_steady)
        real(fp), intent(in) :: u(0:N+1) !heat at current time
        real(fp), intent(in) :: u_prev(0:N+1) !heat at previous time
        integer, intent(in) :: N !number of chunks rod is broken into
        real(fp), intent(in) :: dt !size of time jumps
        logical, intent(out) :: is_steady !says if the function passed in is in a steady state
        real(fp) :: epsilon = 1.0/10**6 !epsilon, this is 10^(-6) as per instructions

        logical :: sum_mask(0:N+1)!this is a mask to use with the sum function to avoid the boundary cells
        real(fp) :: l1_norm !this is equation 2.5 to check steadyness

        sum_mask = .false. !set all cells to false on the mask
        sum_mask(1:N) = .true. !set inner cells to true so it sums only the inner ones
        l1_norm = ((1/(N*dt))*sum(abs(u-u_prev),sum_mask)) 


        if(l1_norm< epsilon)then
            is_steady = .true.
            print *, "Steady state reached! L1 Norm: ", l1_norm
        else
            is_steady = .false.
        end if
        



    end function check_steady_state


end module computeError