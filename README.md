# PINN Solvers on a RISC-V Embedded Platform

A 2024 Andes RISC-V Creative Competition project exploring physics-informed neural networks (PINNs) for solving partial differential equations on a Tinker V embedded platform. The team received the **Bronze Medal in the Application Category**.

The project connects numerical modeling with embedded implementation, using thermal and wave-equation problems as application examples. This repository contains the competition documents and MATLAB visualization scripts.

## Project at a glance

| Item | Description |
| --- | --- |
| Project title | A Physics-Informed Neural Network Processor for Solving Partial Differential Equations |
| Platform | Tinker V, using a RISC-V processor |
| Method | PINN training and inference with governing equations and boundary conditions |
| Applications | Temperature-field estimation and wave propagation |
| Award | Application Category Bronze Medal, 2024 Andes RISC-V Creative Competition |

## Team and contributions

- **Hsin-Cheng Yen (Samuel)** led the team and designed the main system architecture.
- **Tse** implemented the system on the development board.

The competition project includes shared team work, numerical references, and libraries acknowledged in the project documents.

## Documents and demonstration

- [Project proposal in Chinese](第三屆晶心盃RISC-V創意大賽作品企劃書_Samuel_複賽.pdf)
- [Project abstract in Chinese](第三屆晶心盃RISC-V創意大賽作品摘要表格_Samuel_複賽.pdf)
- [Competition presentation](第三屆晶心盃RISC-V創意大賽作品簡報_Samuel_複賽.pdf)
- [Video demonstration](https://youtu.be/g2f3YDMa1qI)

## Repository map

| Path | Purpose |
| --- | --- |
| [`Andes_DEMO/DEMO_1/`](Andes_DEMO/DEMO_1/) | Laplace-equation visualization and analytical reference scripts |
| [`Andes_DEMO/DEMO_2/`](Andes_DEMO/DEMO_2/) | Three-dimensional diffusion-result visualization |
| Root PDF files | Architecture, implementation approach, application examples, and competition presentation |

## Viewing the MATLAB results

Use MATLAB and keep each script's working directory set to its own folder. The scripts read solver output from the parent `Andes_DEMO` directory.

```matlab
cd('Andes_DEMO/DEMO_1')
DEMO_1
```

`DEMO_1.m` expects `Andes_DEMO/Laplace.txt` containing 2,500 numeric values for a 50-by-50 grid. It multiplies the loaded values by 100 before plotting.

```matlab
cd('../DEMO_2')
DEMO_2
```

`DEMO_2.m` expects `Andes_DEMO/Diffusion.txt` containing 8,000 numeric values for a 20-by-20-by-20 grid. It multiplies the loaded values by 1,000 before plotting.

[`Diffusion.txt`](Andes_DEMO/Diffusion.txt) is included in the repository. `Laplace.txt` is an additional input that must be supplied from the corresponding solver output. The full embedded deployment also requires the board implementation and its environment.

## Related research

This competition work is related to my master's research on hardware acceleration of PINN training. The FPGA and 16 nm ASIC results from that research have their own implementation and evaluation conditions. The competition documents describe this RISC-V project.
