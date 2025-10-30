program segfault1
  implicit none

  real, dimension(10) :: a
  integer :: i
  a = 0.
  do i = 1, 5000, 199
    a(i) = i
    print*,a(i)
  end do

end program segfault1
