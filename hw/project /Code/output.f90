! This writes the solution out to disc

module output
    use utility
    use problemSetup !for n and x
    implicit none

    public :: write_data
    public :: output_solution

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

    !wrapper to manage filename generation and output timing
    subroutine output_solution(u, t, tmax, problem_name, iteration_string)
        real(fp), intent(in) :: u(0:N+1)
        real(fp), intent(in) :: t, tmax
        character(len=*), intent(in) :: problem_name, iteration_string
        character(len=100) :: filename_str

        write(filename_str, '(A, A, A, I0, A, A, A)') &
             'data/', 'output_', trim(problem_name), N, '_t', trim(iteration_string), '.dat'
        
        print *, "Writing solution at t/tmax=", t/tmax, " to file: ", trim(filename_str)
        call write_data(trim(filename_str), x, u, N)
    end subroutine output_solution



end module output