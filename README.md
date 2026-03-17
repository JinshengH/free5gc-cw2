# FREE5GC-CW2

## Overview

This project is a coursework implementation for **Kubernetes for Cloud and Edge Network Functions**.  
It is based on the **free5GC** project, but reduced to a lightweight control-plane setup suitable for comparative experiments in constrained environments.

The system deploys the following selected components:

- **NRF (Network Repository Function)**
- **AMF (Access and Mobility Management Function)**
- **MongoDB** as a supporting database

The aim of the coursework is to evaluate whether lightweight 5G Core control-plane functions can be deployed and benchmarked effectively in:

- a **cloud-like Kubernetes environment** using **Minikube**
- an **edge-like Kubernetes environment** using **MicroK8s**

The project focuses on:
- deployment feasibility,
- service validation,
- baseline resource usage,
- HTTP-based benchmarking of the NRF service.

---

## What this project does

This project:

- extracts and adapts a reduced free5GC deployment from the original project,
- keeps only the selected lightweight components needed for the coursework,
- deploys NRF + AMF + MongoDB with Helm on Kubernetes,
- validates that the deployed services are running correctly,
- benchmarks the NRF HTTP endpoint,
- compares cloud-like and edge-like Kubernetes environments.

The deployment is intentionally simplified:
- unnecessary free5GC components are disabled,
- N2 network / extra interfaces are disabled,
- the setup is focused on control-plane evaluation rather than full end-to-end 5G operation.

---

## Environment

The experiments were designed for two VM-based environments:

### Cloud-like environment
- Ubuntu VM
- **Minikube**
- Helm-based deployment
- NRF + AMF + MongoDB

### Edge-like environment
- Ubuntu VM
- **MicroK8s**
- Helm-based deployment
- NRF + AMF + MongoDB

### Main tools used
- **Helm**
- **kubectl**
- **curl**
- **wrk**
- **kubectl top**
- **kubectl logs**

---

## Project structure

```text
FREE5GC-CW2/
├── charts/                     # Helm charts and related deployment files
├── docker/                     # Docker-related files from the reduced project
├── pictures/                   # Screenshots / result evidence
├── commands.sh                 # Main commands used during setup, validation, and testing
├── GenAI_troubleshooting.md    # Notes on GenAI-supported troubleshooting
├── LICENSE
└── README.md
```

## Author

**Jinsheng Huang**  
MSc Advanced Computer Science  
University of Leeds  

This repository was prepared as part of coursework for the module on cloud computing / cloud-native telecom systems.  
It contains a reduced free5GC deployment and related experiment materials for evaluating Kubernetes support in cloud-like and edge-like environments.