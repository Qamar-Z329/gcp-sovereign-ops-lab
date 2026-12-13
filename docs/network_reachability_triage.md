# Layer-by-Layer Network & Service Reachability Triage

Use this structured checklist when a VM (`sov-lab-vm`) or workload cannot reach an internal service, API, or external endpoint during 2nd-level support or incident triage.

## Layer 1 & 2: Interface, Link & Local Stack

Verify the local network interface is up, has the expected private IP (`10.10.1.x`), and routing/ARP state is healthy:

```bash
ip -br addr
ip route
ip neigh