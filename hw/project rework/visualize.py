# Visualize the data files produced in the above simulation setups using Matplotlib.

# Plots for Q (a): Produce one figure for each resolution N = 32, 128, each of which contains four subplots 
# (using plt.subplots(2,2,i), i=1,2,3,4) to show the solution at times
# t/tmax = {0, 0.2, 0.5, 0.8, 1}.

# Plots for Q (f): Produce one figure for each resolution N = 32, 128, each of which has 6
# subplots for the different advection scheme/initial condition combinations. In each subplot
# show the initial and final profiles, at times t = 0 and t = tmax respectively, with different line
# colors. Make this choice of line coloring consistent over all plots

# Plot for Q (g): Produce one figure with two subplots, one for each initial condition. On each
# subplot show the initial profile, and two final profiles. Of the two final profiles, one should
# use ∆tadv = 0.9∆x/|a|, and the other should use ∆tadv = 1.2∆x/|a|.



import matplotlib.pyplot as plt
import glob
import numpy as np

# find all output files
files = sorted(glob.glob("output_*.dat"))

if not files:
    print("No output files found! Run './Advect.ex' first.")
    exit()

plt.figure(figsize=(10, 6))

# loop through files and plot
for fname in files:
    try:
        data = np.loadtxt(fname)
        x = data[:, 0]
        u = data[:, 1]
        
        # plot styling
        if "0000" in fname:
            label = "Initial (t=0)"
            style = 'k--' #black dashed line for initial
        elif "final" in fname:
            label = "Final"
            style = 'r-' #red solid line for final
        else:
            label = fname
            style = '-' #regular line for intermediate steps
            
        plt.plot(x, u, style, label=label, alpha=0.7)
        
    except Exception as e:
        print(f"Skipping {fname}: {e}")

# formatting
plt.title("Simulation Results")
plt.xlabel("Position (x)")
plt.ylabel("Solution (u)")
plt.legend()
plt.grid(True)
plt.savefig("solution_plot.png")
print("Plot saved to solution_plot.png")
plt.show()