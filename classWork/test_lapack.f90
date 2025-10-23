program test_lapack
  implicit none
  integer, parameter :: n=2, nrhs=1, lda=2, ldb=2
  integer :: info
  integer :: ipiv(n)
  double precision :: a(lda,n), b(ldb,nrhs)

  ! Matrix A = [1  2;
  !             3  4]

  ! complete line 12
  a = reshape([1d0, 3d0, 2d0, 4d0], [2,2])
  write(*,*) a

  ! Right-hand side b = [5; 6]
  ! complete line 16
  b = reshape([5d0, 6d0], [2, 1])
  write (*,*) b

  call dgesv(n, nrhs, a, lda, ipiv, b, ldb, info)


  if (info == 0) then
     print *, 'Solution x = ', b
  else
     print *, 'dgesv failed, info = ', info
  end if
end program test_lapack
