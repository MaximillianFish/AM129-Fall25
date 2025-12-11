import numpy as np
import matplotlib.pyplot as plt
import os

def plot_solution(filename, ax, label, color):
    """
    Reads a .dat file containing (x, u) data and plots it.
    """
    if not os.path.exists(filename):
        print(f"Warning: File not found: {filename}")
        return
        
    # Data files contain x in column 0 and u in column 1
    data = np.loadtxt(filename)
    x = data[:, 0]
    u = data[:, 1]
    
    ax.plot(x, u, label=label, color=color, linewidth=2)
    

def visualize_diffusion_case(N=32):
    """
    Sets up the plot and calls plot_solution for the required time steps.
    """
    
    # ----------------------------------------------------------------------
    # 1. Define File Names
    # ----------------------------------------------------------------------
    
    # Initial condition file (t/tmax=0)
    initial_file = f'output_DIFFUSION{N}_t0.0.dat'
    
    # Since the simulation reached steady state very quickly (t/tmax ~ 0.014), 
    # the 'final' file captures the steady state.
    # NOTE: You may need to adjust this filename based on the exact output time 
    # if your parameters change (e.g., 'output_DIFFUSION32_t0.2.dat', etc.)
    final_file = f'output_DIFFUSION{N}_t0.01_final.dat'
    
    
    # ----------------------------------------------------------------------
    # 2. Plotting Setup
    # ----------------------------------------------------------------------
    
    fig, ax = plt.subplots(figsize=(10, 6))
    
    # Plot Initial Condition
    plot_solution(initial_file, ax, label='Initial Condition (t=0)', color='red')
    
    # Plot Final Steady State Solution
    plot_solution(final_file, ax, label=f'Steady State Solution (N={N})', color='blue', )
    
    # ----------------------------------------------------------------------
    # 3. Aesthetics and Output
    # ----------------------------------------------------------------------
    
    ax.set_title(f'1D Diffusion Equation (N={N}): Evolution to Steady State')
    ax.set_xlabel('Spatial Coordinate $x$')
    ax.set_ylabel('Solution $u(x, t)$')
    ax.legend()
    ax.grid(True, linestyle='--', alpha=0.6)
    
    # Set y-limits based on your ICs (1 to -1 for inner domain, 0 to 100 for BCs/ghost cells)
    # The plot should focus on the domain 0 < x < 1
    ax.set_xlim(0, 1.0) 
    ax.set_ylim(-1.5, 101.5) # Extended range to clearly show the final profile

    # Save the plot
    output_png_file = f'Diffusion_N{N}_Evolution.png'
    plt.savefig(output_png_file, dpi=300)
    print(f"\n✅ Plot saved to {output_png_file}")
    
    # If you wanted to include the solution for N=128 on the same plot, 
    # you would adjust the function to take a list of N values.
    
    
if __name__ == '__main__':
    # Run the visualization for the N=32 case first
    visualize_diffusion_case(N=32)

    # Note: To visualize the N=128 case, you would uncomment this line 
    # after updating the N=128 file name in the visualize_diffusion_case function:
    # visualize_diffusion_case(N=128)