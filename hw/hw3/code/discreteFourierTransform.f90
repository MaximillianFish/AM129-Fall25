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
        real (fp), intent(in) :: A(:,:), x(:)
        real (fp), dimension(size(A,1)) :: y
        integer :: j
        y=0.0

        do j = 1, size(A, DIM=2), 1
            y = y + A(:,j) * x(j)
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
        !coloum major, so setting first row to 1/n requires more than just "filling in first row"
        !when i is even value should be 2/N * (cos(k(i)*x))
            !final even row value should be 1/N * (cos(k(i)*x))
        !when i is odd (starting at 3) value should be 2/N * (sin(k(i)*x))


        !first row all set to 1/N
        T(1,:) = 1.0/N

        do i=2, N, 1
            if(mod(i,2)==0) then !even rows
                T(i,:) = (2.0*(cos(k(i)*x)))/N
                if(i==N .or. i+2>N) then !last even row
                    T(i,:) = (cos(k(i)*x))/N !overwrite to correct form
                end if
            end if
            if(mod(i,2) /= 0) then !odd rows
                T(i,:) = (2.0*(sin(k(i)*x)))/N
            end if
        end do

        ! do i=1, N, 1
        !     if(mod(i,2)==0) then !even rows
        !         T(i,:) = (2*(cos(k(i)*x)))/N
        !         T(i,N) = T(i,N)*2.0
        !     end if
        !     if(mod(i,2) /= 0) then !odd rows
        !         T(i,:) = (2*(sin(k(i)*x)))/N
        !         if(i==1) then
        !             T(i,:) = 1.0/N !set whole first row to 1/N
        !         end if
        !     end if
        ! end do




        !!incorrect code. I thought it was iterating difrently becuase of fortran saving stuff in memory a certain way.
        !!also seeing how to make it simpler and work properly
        ! do i=1,N,1 !iterates over coloums
        !     do j=1,N,1 !iterates over rows in that coloumn
        !         if(mod(j,2) == 0) then !even row
        !             T(i,j) = (2*(cos(k(i)*x)))/N
        !             if((i+2) >= N) then !checks if its the last even row
        !                 T(i,j) = (cos(k(i)*x))/N !if its the last even row overwrite to correct form
        !             end if
        !         end if
        !         if(mod(j,2) /= 0) then !odd row
        !             T(i,j) = (2*(sin(k(i)*x)))/N
        !             if(j == 1) then
        !                 T(i,j) = 1.0/N !if first row overwrite to be 1/N
        !             end if
        !         end if
        !     end do
        ! end do

        
    end subroutine discreteFourierTransform_TransMat
    
    !! !! === 3. subroutine: discreteFourierTransform_InvTransMat
    subroutine discreteFourierTransform_InvTransMat(x,k,Tinv)
        real (fp), intent(in) :: x(:)
        real (fp), intent(in) :: k(size(x))
        real (fp), intent(in out) :: Tinv(size(x),size(x))
        integer (fp) :: j
        
        !first column all set to 1
        Tinv(:,1) = 1.0

        do j=2, size(x), 1
            if(mod(j,2)==0) then !even
                Tinv(:,j) = cos(k(j)*x)
            end if
            if(mod(j,2) /= 0) then
                Tinv(:,j) = sin(k(j)*x)
            end if
        end do

    end subroutine discreteFourierTransform_InvTransMat
    
end module discreteFourierTransform
