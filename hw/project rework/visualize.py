import numpy as np
import matplotlib.pyplot as plt
import os
import matplotlib.cm as cm

#config (change as needed)
N_GRID = 32
T_MAX_ADVECTION = 1.0 #assuming T_max for advection is 1.0 (one full rotation)

#universal helper function. did a lot of this off google, smidge vibe, and previous assignements where these files were given to us
def plot_data(problem_name, N, t_ratio, ax, label, color, directory='data/'):
    """Reads and plots a single data file from the simulation output."""
    time_str = f'{t_ratio:.2f}' 
    filename = f'{directory}output_{problem_name}{N}_t{time_str}.dat'
    
    if not os.path.exists(filename):
        print(f"Warning: File not found: {filename}")
        return
        
    data = np.loadtxt(filename)
    x = data[:, 0]
    u = data[:, 1]
    
    ax.plot(x, u, label=label, color=color, linewidth=2, linestyle='-')

#advection plotter. SHows initial and final states
def visualize_advection(problem_name, N):
    """Plots initial and final numerical for advection."""
    
    fig, ax = plt.subplots(figsize=(10, 6))
    
    #plot numerical solutions
    #IC (t=0.0)
    plot_data(problem_name, N, 0.0, ax, 'Numerical Initial (t=0)', 'red')
    
    #final solution (t=tmax)
    plot_data(problem_name, N, 1.0, ax, 'Numerical Final (t=Tmax)', 'blue')
    
    #details
    scheme = problem_name.split('_')[-1]
    ax.set_title(f'1D Advection ({scheme}, N={N}) - Final vs. Initial')
    ax.set_xlabel('Spatial Coordinate $x$')
    ax.set_ylabel('Solution $u(x, t)$')
    ax.set_xlim(0, 1.0)
    ax.set_ylim(-1.1, 1.1)
    ax.legend(loc='upper right', fontsize='small')
    ax.grid(True, linestyle='--', alpha=0.6)

    #save to picture
    output_png_file = f'{problem_name}_N{N}_Analytical.png'
    plt.savefig(output_png_file, dpi=300, bbox_inches='tight')
    print(f"\n Plot saved to {output_png_file}")

#diffusion Plotter
def visualize_diffusion(problem_name, N, num_steps):
    """Plots initial, final, and all intermediate steps for the diffusion case."""
    
    fig, ax = plt.subplots(figsize=(10, 6))
    
    #make time ratios
    output_t_ratios = np.linspace(0.0, 1.0, num_steps + 1)
    
    #use colors to show differnet functions in time
    colors = cm.plasma(np.linspace(0.2, 1.0, len(output_t_ratios)))
    
    for i, t_ratio in enumerate(output_t_ratios):
        label_text = f't/tmax={t_ratio:.2f}'
        plot_color = 'red' if t_ratio == 0.0 else ('blue' if t_ratio == 1.0 else colors[i])
        
        plot_data(problem_name, N, t_ratio, ax, label_text, plot_color)

    #details
    ax.set_title(f'1D Diffusion Equation (N={N}): Evolution to Steady State')
    ax.set_xlabel('Spatial Coordinate $x$')
    ax.set_ylabel('Solution $u(x, t)$')
    ax.set_xlim(0, 1.0) 
    ax.set_ylim(-10, 110)
    ax.legend(loc='center left', bbox_to_anchor=(1, 0.5), fontsize='small')
    ax.grid(True, linestyle='--', alpha=0.6)

    #save to picture
    output_png_file = f'{problem_name}_N{N}_Evolution.png'
    plt.savefig(output_png_file, dpi=300, bbox_inches='tight')
    print(f"\n Plot saved to {output_png_file}")


if __name__ == '__main__':
    


    #     uncomment the case you want to plot after running the Fortran code for it.
    
    # visualize_diffusion(problem_name='DIFFUSION', N=N_GRID, num_steps=10)
    #  visualize_advection(problem_name='ADVECTION_UPWIND', N=N_GRID)
    # visualize_advection(problem_name='ADVECTION_CENTERED', N=N_GRID)
    visualize_advection(problem_name='ADVECTION_LAX_WENDROF', N=N_GRID)
