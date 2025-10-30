! File: discreteFourierTransform.f90
! Purpose: Provides discrete Fourier transformation matrices

module discreteFourierTransform
    
    use utility, only : fp, pi
    
    implicit none
    
contains

    ! elemental function exact_sol(x) result(sol)
    !     real (fp), intent(in) :: x
    !     real (fp) :: sol
    !     sol = exp(sin(x)) - exp(cos(3*x))
    ! end function exact_sol
    
    !! !! === 1. function: matvecprod
    function matvecprod(A,x) result(y)
        real (fp), allocatable, intent(in) :: A(:,:), x(:)
        real (fp), dimension(size(A,1)) :: y
        integer (fp) :: tracker

        do tracker = 1, size(A, DIM=2), 1
            y = A(:,tracker) * x(tracker)
        end do


    end function matvecprod
    ! function: discreteFourierTransform_TransMat
    ! purpose: Fill transformation matrix for a discrete Fourier transform
    !          on a given domain, and return compatible set of wavenumbers
    subroutine discreteFourierTransform_TransMat(x,k,T)
        implicit none
        real (fp), intent(in)     :: x(:)
        real (fp), intent(out)    :: k(size(x))
        real (fp), intent(in out) :: T(size(x),size(x))
        
        ! Local variables
        integer :: N, i
        real (fp) :: om, dx
        
        ! Set sizes and base wavenumber
        N = size(x)
        dx = x(2) - x(1)
        om = 2*pi/(N*dx)
        
        ! Set wavenumbers
        k(1) = 0.0_fp
        do i=2,N,2
            k(i) = i*om/2
            if (i+1 <= N) then
                k(i+1) = k(i)
            end if
        end do
        
        !! !! === 2. Add your code to fill T here
        
        
    end subroutine discreteFourierTransform_TransMat
    
    !! !! === 3. subroutine: discreteFourierTransform_InvTransMat
    
end module discreteFourierTransform
