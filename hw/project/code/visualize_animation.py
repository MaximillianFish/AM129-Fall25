import matplotlib.pyplot as plt
import matplotlib.animation as animation
import numpy as np
import glob
import os
import re

# Ensure the output directory exists
if not os.path.exists('videos'):
    os.makedirs('videos')

# --- NEW HELPER FUNCTION FOR ROBUST SORTING ---
def get_frame_number(filename):
    """
    Extracts the integer frame number from a filename like 'output_0001.dat'.
    Returns a very large number if no digits are found (e.g., 'output_final.dat').
    """
    # Extract all digits from the filename
    digits = re.sub(r'\D', '', filename)
    
    # If the file has no digits (like 'output_final.dat'), assign a large number
    if not digits:
        return float('inf') 
    
    return int(digits)
# ---------------------------------------------


def create_video():
    # 1. Find all output files and sort them numerically using the robust function
    # Files with no digits (like 'output_final.dat') will be placed at the end.
    files = sorted(glob.glob("output_*.dat"), key=get_frame_number)

    if not files:
        print("Error: No 'output_*.dat' files found. Run the Fortran code first.")
        return

    # 2. Read all data frames (u vs x)
    data_frames = []
    # Get the x-coordinates and max/min u from the first file
    data_t0 = np.loadtxt(files[0])
    x = data_t0[:, 0]
    
    # Read all files and track global min/max for y-axis stabilization
    all_u = []
    for fname in files:
        # We only want to animate files that are numerically named. Skip the final file.
        if "final" in fname:
            continue
            
        data = np.loadtxt(fname)
        data_frames.append(data[:, 1]) # only store the U (solution) values
        all_u.append(data[:, 1])

    all_u = np.array(all_u)
    
    # Calculate stable y-limits
    ymin = np.min(all_u) * 1.1
    ymax = np.max(all_u) * 1.1
    
    # Define the time step interval used in Fortran (dt_write)
    dt_write = 0.05 
    
    # 3. Create the figure (using fixed dimensions for 1D plot)
    fig, ax = plt.subplots(figsize = (10, 6), dpi=100) 
    ax.set_xlabel('Position (x)', fontsize='x-large')
    ax.set_ylabel('Solution (u)', fontsize='x-large')
    ax.set_ylim(ymin, ymax)
    ax.set_xlim(x.min(), x.max())
    
    # Initialize the line plot for the first frame
    line, = ax.plot(x, data_frames[0], linestyle='-', linewidth=2, color='blue')
    
    ax.set_title(f'1D Advection Wave (Time: {0.0:.2f})', fontsize='xx-large')
    
    # 4. Create animation function (adapted from your particle code)
    def create_animation(i):
        # i is the frame index
        
        # Update the y-data of the line
        line.set_ydata(data_frames[i])
        
        # Calculate time for the title
        current_time = float(i) * dt_write 
        ax.set_title(f'1D Advection Wave (Time: {current_time:.2f})', fontsize='xx-large')
        
        return line,
    
    # 5. Save the plot
    run_name = "advection_upwind" 
    
    # The interval (ms) controls the speed. 33ms is ~30 FPS.
    ani = animation.FuncAnimation(fig, create_animation, repeat=True,
                                  frames=len(data_frames), interval=33, blit=True)
    
    writer = animation.FFMpegWriter(fps=30, bitrate=1800)
    ani.save(f'videos/{run_name}.mp4', writer=writer)
    plt.close()
    print(f"Animation saved to videos/{run_name}.mp4")

if __name__ == "__main__":
    create_video()