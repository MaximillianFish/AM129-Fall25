import matplotlib.pyplot as plt
import numpy as np
import sys

def plot_trajectories(data_file):
    run_name = (data_file.split('.')[0]).split('/')[-1]


    masses = np.loadtxt(data_file,max_rows=1)
    # Read in data file
    data = np.loadtxt(data_file, skiprows=1)
    

    #Figuring out center of mass of system


    # unpack position data
    x1 = data[:, 0]
    y1 = data[:, 1]
    x2 = data[:, 2]
    y2 = data[:, 3]
    
    # Create figure and plot trajectories
    fig,ax = plt.subplots()

    #plotting center of mass
    ax.plot(centerX,centerY, '-g', linewidth=2)
    
    ax.plot(x1, y1, '-r.', linewidth=2)
    ax.plot(x2, y2, '-b.', linewidth=2)
    ax.set_aspect('equal')
    ax.legend(['Particle 1','Particle 2'])
    ax.set_xlabel('x',fontsize='x-large')
    ax.set_ylabel('y',fontsize='x-large')
    ax.set_title('Trajectory of particles',fontsize='xx-large')

    # Show and save figure
    plt.savefig('images/'+run_name+'.pdf')
    plt.show()

    return


if __name__=="__main__":
    # get data file from command line
    if len(sys.argv) < 2:
        sys.exit('Usage: python plotter.py <data_file>')
    data_file = sys.argv[1]

    # plot data
    plot_trajectories(data_file)
