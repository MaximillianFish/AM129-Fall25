! This writes the solution out to disc

module output
    use utility
    implicit none

    public :: write_data

contains

    subroutine write_data(filename, x, u, N) !taken and modified from homework 3
        character(len=*), intent(in) :: fileName
        real(fp), intent(in) :: x(0:N+1)
        real(fp), intent(in) :: u(0:N+1)
        integer, intent(in) :: N

        integer :: i, file_num
        file_num = 20

        open (unit=file_num, file=fileName, status="replace")
        do i = 1, N
            write (file_num, *) x(i), u(i)
        end do
        close (20)
    end subroutine write_data



end module output