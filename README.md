# Maxwell's Equations: Electromagnetic Plane Wave

## Problem Statement

**Assignment: Electromagnetic Plane Wave Propagation in Free Space**

Consider a monochromatic electromagnetic plane wave propagating in free space along the positive \(x\)-direction.

The electric field is polarized along the \(y\)-direction, while the magnetic field is polarized along the \(z\)-direction.

Using Maxwell's equations in free space, derive the mathematical expressions for the electric and magnetic fields and implement a MATLAB simulation to investigate their spatial and temporal behavior.

Your simulation must satisfy the following requirements:

1. Define the fundamental physical constants, including the speed of light, vacuum permittivity, vacuum permeability, and free-space wave impedance.
2. Calculate the wavelength, frequency, angular frequency, and wave number of the electromagnetic wave.
3. Derive and implement the electric and magnetic field expressions.
4. Plot the spatial distributions of the electric and magnetic fields.
5. Compare the normalized electric and magnetic fields and investigate their phase relationship.
6. Develop an animation illustrating the propagation of both fields in free space.
7. Indicate the wavelength on the electric-field animation and demonstrate its movement with the propagating wave.
8. Export the simulation figures and animation files.

**Simulation parameters:**

- Wavelength: $\lambda_0 = 1\,\mu\text{m}$
- Electric-field amplitude: $E_0 = 1\,\text{V/m}$
- Propagation direction: \(+x\)
- Electric-field polarization: \(y\)-direction
- Magnetic-field polarization: \(z\)-direction
- Medium: Free space

The implementation must be performed in MATLAB without relying on specialized electromagnetic simulation toolboxes.

---

## Solution

### 1. Maxwell's Equations in Free Space

In a source-free region of free space, Maxwell's equations are given by:

**Gauss's law for electricity:**

$$
\nabla \cdot \mathbf{E} = 0
$$

**Gauss's law for magnetism:**

$$
\nabla \cdot \mathbf{B} = 0
$$

**Faraday's law of electromagnetic induction:**

$$
\nabla \times \mathbf{E}
= -\frac{\partial \mathbf{B}}{\partial t}
$$

**Ampère-Maxwell law:**

$$
\nabla \times \mathbf{H}
= \frac{\partial \mathbf{D}}{\partial t}
$$

For free space,

$$
\mathbf{D} = \varepsilon_0 \mathbf{E}
$$

$$
\mathbf{B} = \mu_0 \mathbf{H}
$$

Therefore, the curl equations become:

$$
\nabla \times \mathbf{E}
= -\mu_0 \frac{\partial \mathbf{H}}{\partial t}
$$

$$
\nabla \times \mathbf{H}
= \varepsilon_0 \frac{\partial \mathbf{E}}{\partial t}
$$

### 2. Electromagnetic Wave Equation

Taking the curl of Faraday's law,

$$
\nabla \times (\nabla \times \mathbf{E})
= -\mu_0 \frac{\partial}{\partial t}
(\nabla \times \mathbf{H})
$$


Using the vector identity,

$$
\nabla \times (\nabla \times \mathbf{E})=
\nabla(\nabla \cdot \mathbf{E}) -
\nabla^2 \mathbf{E}
$$

and applying Gauss's law,

$$
\nabla \cdot \mathbf{E} = 0
$$

we obtain:

$$
-\nabla^2 \mathbf{E} =
-\mu_0 \varepsilon_0
\frac{\partial^2 \mathbf{E}}{\partial t^2}
$$

Thus, the electric-field wave equation is:

$$
\boxed{
\nabla^2 \mathbf{E} -
\mu_0 \varepsilon_0
\frac{\partial^2 \mathbf{E}}{\partial t^2}
= 0
}
$$

Similarly, the magnetic field satisfies:

$$
\boxed{
\nabla^2 \mathbf{H} -
\mu_0 \varepsilon_0
\frac{\partial^2 \mathbf{H}}{\partial t^2}
= 0
}
$$

### 3. Plane Wave Representation

For a plane wave propagating in the positive $x$-direction, the electric and magnetic fields are polarized along the $y$- and $z$-directions, respectively.

The electric field is expressed as:

$$
\boxed{
\mathbf{E}(x,t)
= \hat{\mathbf{y}} E_0
\cos(kx-\omega t)
}
$$

The magnetic field is:

$$
\boxed{
\mathbf{H}(x,t)
= \hat{\mathbf{z}} H_0
\cos(kx-\omega t)
}
$$

where

$$
k = \frac{2\pi}{\lambda_0}
$$

is the wave number, and

$$
\omega = 2\pi f_0
$$

is the angular frequency.

The free-space dispersion relation is:

$$
\boxed{\omega = c_0 k}
$$

Consequently,

$$
\boxed{f_0 = \frac{c_0}{\lambda_0}}
$$

### 4. Electric and Magnetic Field Relationship

For a plane electromagnetic wave in free space, the electric and magnetic field amplitudes are related through the intrinsic impedance of free space:

$$
\boxed{
\eta_0 = \sqrt{\frac{\mu_0}{\varepsilon_0}}
}
$$

Therefore,

$$
\boxed{
H_0 = \frac{E_0}{\eta_0}
}
$$

The electric field, magnetic field, and propagation direction are mutually perpendicular.

Their orientations satisfy:

$$
\boxed{
\mathbf{E} \times \mathbf{H}
\parallel +\hat{\mathbf{x}}
}
$$

Both fields oscillate in phase in free space.


### 5. Simulation Parameters

The MATLAB simulation uses the following physical constants:

| **Parameter** | **Symbol** | **Value** |
|---|---|---|
| Speed of light | $c_0$ | $2.99792458\times10^8$ m/s |
| Vacuum permeability | $\mu_0$ | $4\pi\times10^{-7}$ H/m |
| Vacuum permittivity | $\varepsilon_0$ | $1/(\mu_0c_0^2)$ F/m |
| Free-space impedance | $\eta_0$ | Approximately $376.73\ \Omega$ |

The wavelength is set to:

$$
\lambda_0 = 1\times10^{-6}\ \text{m}
$$

The electric-field amplitude is:

$$
E_0 = 1\ \text{V/m}
$$

The corresponding frequency is calculated as:

$$
f_0 = \frac{c_0}{\lambda_0}
\approx 299.7925\ \text{THz}
$$

The magnetic-field amplitude is obtained from the free-space impedance:

$$
H_0 = \frac{E_0}{\eta_0}
\approx 2.6544\times10^{-3}\ \text{A/m}
$$

The spatial domain covers five wavelengths:

$$
0\leq x\leq 5\lambda_0
$$

The fields are evaluated at different time instants to demonstrate electromagnetic wave propagation in free space.


### 6. Simulation Results

#### 6.1 Electric and Magnetic Field Distributions

The first figure presents the spatial distributions of the electric and magnetic fields at the initial time.

<p align="center">
  <img src="Results/01_Electromagnetic_Fields.png" width="400">
</p>

#### 6.2 Normalized Field Comparison


The electric and magnetic fields are normalized by their respective amplitudes:

$$
\frac{E_y(x,t)}{E_0} =
\cos(kx-\omega t)
$$

$$
\frac{H_z(x,t)}{H_0} =
\cos(kx-\omega t)
$$

This comparison demonstrates that the two fields have identical normalized spatial profiles and oscillate in phase in free space.


<p align="center">
  <img src="Results/02_Field_Comparison.png" width="400">
</p>

#### 6.3 Electromagnetic Wave Animation

The following animation illustrates the propagation of the electric and magnetic fields along the positive \(x\)-direction.

The wavelength is indicated by a moving marker on the electric-field plot.


<p align="center">
  <img src="(Results/Maxwell_Wave_Animation.gif" width="400">
</p>

### 7. Physical Interpretation

The simulation demonstrates the fundamental properties of a plane electromagnetic wave in free space:

- The electric and magnetic fields are transverse to the propagation direction.
- Both fields oscillate in phase.
- The ratio of their amplitudes is determined by the free-space impedance.
- The wave propagates at the speed of light.
- The wavelength remains constant during propagation.
- The direction of energy propagation is determined by the Poynting vector:


$$
\boxed{
\mathbf{S} = \mathbf{E} \times \mathbf{H}
}
$$


For the specified field orientations, the Poynting vector points in the positive \(x\)-direction.

### 8. Conclusion

A MATLAB simulation of a monochromatic electromagnetic plane wave propagating in free space was developed using Maxwell's equations.

The analytical expressions for the electric and magnetic fields were implemented, and their spatial distributions, amplitude relationship, and temporal propagation were investigated.

The numerical results are consistent with the fundamental properties of electromagnetic plane waves in free space.

---

## Project Structure

```text
Maxwell-Plane-Wave/
│
├── Maxwell_Plane_Wave.m
│
├── README.md
│
└── Results/
    ├── 01_Electromagnetic_Fields.png
    ├── 02_Field_Comparison.png
    └── Maxwell_Wave_Animation.gif
```

## Requirements

- MATLAB
- No

## Author

**Douman**  
PhD Student in Photonics  
University of Tabriz

Research Interests: Photonic Crystals, Nonlinear Optics, Excitonic Physics, and Scientific Computing.

**License**
This project is intended for educational and scientific computing purposes.
