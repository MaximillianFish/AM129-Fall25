# file: animate.py
# Author: Sean Riedel

import matplotlib.pyplot as plt
import matplotlib.animation as animation
import numpy as np
import sys

def create_video(fname):
    # get run name
    run_name = (fname.split('.')[0]).split('/')[-1]

    # Read in data file - only load needed columns
    data = np.loadtxt(fname, usecols=(0,1,2,3))
    
    # unpack position data
    x1, y1, x2, y2 = data.T
    
    # get min/max x and y values using numpy
    xmin = min(x1.min(), x2.min())
    ymin = min(y1.min(), y2.min())
    xmax = max(x1.max(), x2.max())
    ymax = max(y1.max(), y2.max())
    
    scaler = 0.15
    xrange = xmax - xmin
    yrange = ymax - ymin
    xmin -= scaler * xrange
    xmax += scaler * xrange
    ymin -= scaler * yrange
    ymax += scaler * yrange
    
    # create a figure
    fig, ax = plt.subplots(figsize = (6,6), dpi=40) 
    ax.set_xlabel('x', fontsize='x-large')
    ax.set_ylabel('y', fontsize='x-large')
    ax.set_ylim(ymin, ymax)
    ax.set_xlim(xmin, xmax)
    ax.set_aspect('equal')
    
    # plot first time step
    trail1, = ax.plot([], [], linestyle='-', linewidth=1, color='red' )
    trail2, = ax.plot([], [], linestyle='-', linewidth=1, color='blue')
    particle1, = ax.plot(x1[0], y1[0], marker='o', markersize=4, linestyle='', color='red' )
    particle2, = ax.plot(x2[0], y2[0], marker='o', markersize=4, linestyle='', color='blue')
    
    ax.legend(['Particle 1', 'Particle 2'])
    ax.set_title('Trajectory of particles', fontsize='xx-large')
    
    # create animation function
    trail_len = 20
    def create_animation(i):
        start = max(0, i - trail_len)
        # update trails
        trail1.set_data(x1[start:i+1], y1[start:i+1])
        trail2.set_data(x2[start:i+1], y2[start:i+1])
        # update current positions
        particle1.set_data([x1[i]], [y1[i]])
        particle2.set_data([x2[i]], [y2[i]])
        return trail1, trail2, particle1, particle2
    
    # get number of frames
    skip = 2
    
    # save the plot
    ani = animation.FuncAnimation(fig, create_animation, repeat=True,
                                  frames=range(0, len(x1), skip), interval=10, blit=True)
    writer = animation.FFMpegWriter(fps=30, bitrate=1800)
    ani.save('videos/'+run_name+'.mp4', writer=writer)
    plt.close()

if __name__ == "__main__":
    # get data file 
    if len(sys.argv) < 2:
        sys.exit('Usage: python animate.py <data_file>')

    # create video
    create_video(sys.argv[1])
