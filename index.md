# fluid-sim

By Wade Cheng, Liam Walker. Project webpage URL at
<https://wade-cheng.github.io/fluid-sim>.
[Final Report for Project](_static/final.pdf)

## Summary

We plan on implementing a smoothed-particle hydrodynamics parallel fluid
simulation. We will compare how the algorithms we implement derive
performance on the CPU (testing on our Macbooks) compared to on the GPU
(using the Gates clusters).

## Challenge

Fluid particles might act on any other fluid particle, which is too many
interactions to be efficient.

Every time step, metadata for every particle needs to be updated. Also,
particles are only affected by neighbors up to a chosen radius. These
two together mean memory locality can be tricky to obtain. The operation
doesn't seem very compute-heavy so our machines may be memory-bound on
this workload, and we will have to code around this.

Computations between two particles are symmetric by design, so
theoretically only half the number of accesses are necessary here.

## Starting resources

We will start the code from scratch. We have some references to start
with:

- Math: [Particle-Based Fluid Simulation for Interactive
  Applications](https://www.researchgate.net/publication/231514052_Particle-Based_Fluid_Simulation_for_Interactive_Applications),
  Müller et al.
  - 2D kernel formulas: [SPH Based Shallow Water
    Simulation](https://doi.org/10.2312/PE/vriphys/vriphys11/039-046),
    Solenthaler et al.

- Implementation guide: [Implementing SPH in 2D,
  Schuermann](https://lucasschuermann.com/writing/implementing-sph-in-2d)

<!-- -->

- Some optimization ideas: [A Parallel SPH Implementation on Multi-Core
  CPUs](https://doi.org/10.1111/j.1467-8659.2010.01832.x), Ihmsen et al.

## Goals

### Plan to achieve

- A parallel fluid simulation and analysis of why we were able to get
  the speedup we did. The speedup analysis could look at
  problem-constrained scaling, or also time-constrained scaling to see
  how we can push for more particles while maintaining a set framerate.

### Extra goals

- live demo of the particle simulation (route the parallel fluid
  simulation into some renderer)

## Platform choice

CPU architecture is less affected by complicated, branching code. This
can let us find and implement interesting structures that give ability
to parallelize more. In constrast, GPU architecture has higher memory
bandwidth and threads that may lead to different solutions for computing
the same problem efficiently.

For specific platforms, we will investigate our Apple silicon CPUs as
well as Gates cluster GPUs.

## Schedule

### Week of Nov 15

- Work on minimal sequential implementation

### Week of Nov 22

- Project Milestone Report (due Monday, Nov 23rd)

- Parallelize, find data structures to use.

### Week of Nov 29

- (November 28, Liam) Added benchmarking mode to program which allows for control of the
  following parameters: (1) number of trials (this is chosen so that we can take several samples
  and average them out so that we do not end up with outliers); (2) number of simulation steps (
  this lets us directly control how many iterations of our fluid simulation loop we perform and
  through control of this parameter, we can observe how the performance of the program changes);
  (3) warmup steps (this is done so that we can collect data that does not measure the impact of
  startup, if we so choose). TBD: what varying of initial parameters we will use to tease out
  insights about the parallelization potential of our program.

- (November 30, Liam) After completing the sequential implementation, have parallelized the
  density and pressure calculation across destination particles using thread-level parallelism.

- (December 1, Liam) Added files for benchmarking and functionality testing. For primary scale
  benchmarking, we have small, medium, and large lattices with initial velocities of zero. The
  number of particles in the small lattice is 256 (16 x 16 grid), medium lattice is 1024 (32 x
  32 grid), and large lattice is 4096 (64 x 64 grid). This gives us an opportunity to check the
  performance of our simulator across orders of magnitude. We also include tests of neighbor
  checking, gravity, and boundary checking.

- (December 4, Liam) Changed approach for checking for neighbors. Instead of having to check
  all pairs of coordinates, we superimpose a grid of squares onto our 2D space and check 
  membership in neighboring cells. Also changed some constant values for more optimal simulation.
  Changes make for significant speedup.

- (December 6, Liam) Added shared memory parallelism through threads for the computation of forces
  acting on particles. Approach demonstrated more ability to parallelize than previous approaches.

- (December 7, Liam) Added graphs of performance on the M4 Pro MacBook Pro. Plots measure the
  computational and total speedup versus the number of cores being used.

- (December 8, Liam) Added shared memory parallelism through threads for the integration step in the
  computation. Want to add GPU parallelization next, as the problem has several phases that are essentially
  embarrassingly parallel. Also added a test file with over 10,000 particles to better demonstrate the
  potential for speedup in large workloads.

- (December 9, Liam) Added CUDA/GPU implementation and tested program performance on machine with an
  RTX 2060 Super / Intel i7-9700k.

- (December 10, Liam) Added additional GPU and CPU statistics and figures to the final project report.
- Final Project Report (due Thursday, Dec 10th, 11:59pm)

```{toctree}
:hidden:


```

<!--
if we need e.g. a page named "hi," add `./hi.md`, give it a title in the md code (`## hi`) and add `hi` above

this might work locally but break on github pages because the pages site's homepage is https://wade-cheng.github.io/fluid-sim and not https://wade-cheng.github.io/, so double check.
-->
