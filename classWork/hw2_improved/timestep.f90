! File: timestep.f90
! Author: Ian May
! Purpose: Provide subroutines to march particle state forward in time

module timestep
    
    use utility, only: fp
    
    implicit none
    private
    
    public :: take_step
    
contains
    
    subroutine take_step(dt,mass,pos_old,mom_old,pos_new,mom_new, nDim)
        implicit none
        integer,   intent(in) :: nDim
        real (fp), intent(in) :: dt
        real (fp), intent(in) :: mass(2)
        real (fp), intent(in) :: pos_old(nDim,2)
        real (fp), intent(in) :: mom_old(nDim,2)
        real (fp), intent(out) :: pos_new(nDim,2)
        real (fp), intent(out) :: mom_new(nDim,2)
        ! All local variables
        real (fp) :: vel(nDim,2)
        real (fp) :: acc_old(nDim,2)
        real (fp) :: acc_new(nDim,2)
        
        !! Velocity at current state
        vel(:,1) = mom_old(:,1)/mass(1)
        vel(:,2) = mom_old(:,2)/mass(2)
        
        ! Acceleration at current state
        acc_old = compute_acceleration(mass,pos_old, nDim)
        
        !! Update position
        pos_new = pos_old + dt*vel + 0.5_fp*dt**2 * acc_old ! best answer
        
        !! Recalculate acceleration and update velocity
        acc_new = compute_acceleration(mass, pos_new, nDim)
        vel = vel + 0.5_fp*dt*(acc_old+acc_new)
        
        ! update momentum from new velocity
        mom_new(:,1) = mass(1)*vel(:,1)
        mom_new(:,2) = mass(2)*vel(:,2)
    end subroutine take_step
    
    function compute_acceleration(mass,pos, nDim) result(acc)
        implicit none
        integer,   intent(in) :: nDim
        real (fp), intent(in) :: mass(2)     ! Mass of each particle
        real (fp), intent(in) :: pos(nDim,2)    ! Position of each particle
        real (fp) :: acc(nDim,2)                ! Output acceleration of each particle
        
!!! Step 1a: Local variables
        real (fp) :: dist
        real (fp), dimension(nDim) :: force
        
!!! Step 1b: Find the distance between particles
        dist = norm2(pos(:,2)-pos(:,1)) ! best answer
        
        
        ! Calculate force from inverse square law
        ! Notice that there is an extra power of dist in the denominator
        ! This converts (pos(:,2) - pos(:,1)) to a unit vector
        
        force = mass(1)*mass(2)*(pos(:,2) - pos(:,1))/dist**3
        
!!! Step 1c: Scale force to get accelerations
        acc(:, 1) = force/mass(1)
        acc(:, 2) = -force/mass(2)
        
        
    end function compute_acceleration
    
end module timestep
