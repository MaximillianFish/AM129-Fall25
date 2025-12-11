! This writes the solution out to disc

module output
    use utility, only : fp
    implicit none

    private
    public :: write_sol

contains

    subroutine write_sol(filename, x, u, N)
        character(len=*), intent(in) :: filename
        real(fp), intent(in) :: x(0:N+1)
        real(fp), intent(in) :: u(0:N+1)
        integer, intent(in) :: N
        
        integer :: i, unit_num, io_status

        ! arbitrary unit number
        unit_num = 20 

        open(unit=unit_num, file=filename, status='replace', action='write', iostat=io_status)
        
        if (io_status /= 0) then
            print *, "Error: Could not open file: ", filename
            return
        end if

        ! write header
        ! write(unit_num, *) "# X, U"

        ! write data: Interior points only (1 to N)
        ! if you want to see ghost cells, change loop to 0, N+1
        do i = 1, N
            write(unit_num, *) x(i), u(i)
        end do

        close(unit_num)
        
    end subroutine write_sol

end module output