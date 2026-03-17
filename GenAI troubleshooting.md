During development, GenAI was used mainly as a troubleshooting assistant rather than as an automatic coding tool.

1. Helm chart default deployment was too large
The default free5gc-helm chart enabled many network functions and supporting components, which was too heavy for the coursework setup and made controlled comparison difficult. GenAI was used to help inspect the chart structure, identify which components were not required, and suggest a reduced configuration focused only on NRF, AMF, and MongoDB. The final deployment choice and validation were carried out manually by checking pod status, services, and logs.

2. Disabling N2 network and extra interfaces
The initial values configuration included N2 network and additional interface-related settings intended for more complete telecom scenarios. These settings increased deployment complexity and were unnecessary for the selected control-plane experiment. GenAI was used to reason about whether these interfaces were required for the chosen NRF + AMF setup and to suggest simplifying the values file by disabling N2 network and extra interfaces. The modified configuration was then tested manually until the deployment ran successfully.

3. Confirming Helm installation dependencies
Another issue was ensuring that all required Helm deployment dependencies were available before installation. GenAI was used to help identify the necessary prerequisites, such as Kubernetes readiness, namespace creation, metrics support, and supporting services like MongoDB. After that, the environment was prepared manually and the Helm deployment was verified using kubectl commands, logs, and service checks.

Overall, GenAI supported troubleshooting, configuration simplification, and deployment reasoning, but all final deployment, validation, and performance testing steps were executed and checked manually.