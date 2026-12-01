# Example Wireviz Kroki Diagram

```wireviz
connectors:
  10.0.200.21:
    type: OPS-WS01
    subtype: AVO-OCC
    pinlabels: [udp:any:src, udp:11150:dest]
  10.0.100.11:
    type: VMC-A
    subtype: VMS
    pinlabels: [36000:udp:dest, any:udp:src]

cables:
  Dataflow:
    category: bundle
    wirecount: 2
    colors: [RD, BK, YE]

connections:
  -
    - 10.0.200.21: [udp:any:src, udp:11150:dest]
    - Dataflow: [1, 2]
    - 10.0.100.11: [36000:udp:dest, any:udp:src]
```

```graphviz
digraph avo_occ {
    node [shape=record];
    rankdir=BT;
    "ops-ws01" [label="OPS-WS01 | AVO-OCC | 10.0.200.21 | { udp | udp } | {<f0> 49152-65535 | <f1> 11150 }"];
    "vmc-a" [label="VMC-A | VMS | 10.0.100.11 | { udp | udp } | {<f0> 49152-65535 | <f1> 36000 }"];

    "ops-ws01":f0 -> "vmc-a":f1 [id = 0];
    "vmc-a":f0 -> "ops-ws01":f1 [id = 0];
}
```

# Proliant DL360 Gen10
- 1U
- Weight: 35.86lbs Max
- Width: 17.11" (Standard EIA 19" Rack)
- Depth: 27.83"

# MCE Datacenter DS0:
- Pelican
- Super-V-Series-7U-30
- $2041.89
  
```rackdiag
rackdiag {
  7U; // 123lbs (Limit=170) + 65lbs = 188lbs
  description = "MCE Datacenter DS1: Infra";
  7: MCE-RKVM01; // ~8lbs
  6: MCE-SW03; // ~13lbs, 12.9" Depth
  5: MCE-ADMIN01; // 36lbs, 28" Depth
  3: MCE-DATA01 [2U]; // 66lbs, 27" Depth
  2: ;
  1: ; 
}
```

# MCE Datacenter DS1:
- Pelican
- Super-V-Series-7U-30
- $2041.89
  
```rackdiag
rackdiag {
  7U; // 126lbs (Limit=170) + 65lbs = 191lbs
  description = "MCE Datacenter DS2: Server Primary";
  7: MCE-SW01; // 18lbs, 18.5" Depth
  6: MCE-VM01; // 36lbs, 28" Depth
  5: MCE-CSCSVR01; // 36lbs, 28" Depth
  4: MCE-CSCSVR02; // 36lbs, 28" Depth
  3: ;
  2: ;
  1: ;
}
```

# MCE Datacenter DS2:
- Pelican
- Super-V-Series-7U-30
- $2041.89
  
```rackdiag
rackdiag {
  7U; // 126lbs (Limit=170) + 65lbs = 191lbs
  description = "MCE Datacenter DS2: Server Secondary";
  7: MCE-SW02; // 18lbs, 18.5" Depth
  6: MCE-VM02; // 36lbs, 28" Depth
  5: MCE-CSCSVR03; // 36lbs, 28" Depth
  4: MCE-CSCSVR04; // 36lbs, 28" Depth
  3: ;
  2: ;
  1: ;
}
```


```wireviz
connectors:
  NEXUS01:
    type: Switch
    pinlabels: [eth0/0]
  VIOLENTCORE:
    type: Computer
    pinlabels: [eth0]

cables:
  VLAN:
    category: bundle
    wirecount: 1

connections:
  -
    - NEXUS01: [eth0/0]
    - VLAN: [1]
    - VIOLENTCORE: [eth0]
```

```graphviz
digraph galaxyforestlabs {
    node [shape=record];
    rankdir=lr;
    coresw01 [
      label="coresw01 |
      Manufacture: Cisco | 
      Part Number: Catalyst WS-C3850-48P |
      <f0> rj45, gi1/0/0 |
      <f1> rj45, gi1/0/1 |
      <f2> rj45, gi1/0/2 |
      <f3> rj45, gi1/0/3 |
      <f4> rj45, gi1/0/4 |
      <f5> rj45, gi1/0/5 |
      <f6> rj45, gi1/0/6 |
      <f7> rj45, gi1/0/7 |
      <f8> rj45, gi1/0/8 |
      <f9> rj45, gi1/0/9 |
      <f10> rj45, gi1/0/10 |
      <f11> rj45, gi1/0/11 |
      <f12> rj45, gi1/0/12 |
      <f13> rj45, gi1/0/13 |
      <f14> rj45, gi1/0/14 |
      <f15> rj45, gi1/0/15 |
      <f16> rj45, gi1/0/16 |
      <f17> rj45, gi1/0/17 |
      <f18> rj45, gi1/0/18 |
      <f19> rj45, gi1/0/19 |
      <f20> rj45, gi1/0/20 |
      <f21> rj45, gi1/0/21 |
      <f22> rj45, gi1/0/22 |
      <f23> rj45, gi1/0/23 |
      <f24> rj45, gi1/0/24 |
      <f25> rj45, gi1/0/25 |
      <f26> rj45, gi1/0/26 |
      <f27> rj45, gi1/0/27 |
      <f28> rj45, gi1/0/28 |
      <f29> rj45, gi1/0/29 |
      <f30> rj45, gi1/0/30 |
      <f31> rj45, gi1/0/31 |
      <f32> rj45, gi1/0/32 |
      <f33> rj45, gi1/0/33 |
      <f34> rj45, gi1/0/34 |
      <f35> rj45, gi1/0/35 |
      <f36> rj45, gi1/0/36 |
      <f37> rj45, gi1/0/37 |
      <f38> rj45, gi1/0/38 |
      <f39> rj45, gi1/0/39 |
      <f40> rj45, gi1/0/40 |
      <f41> rj45, gi1/0/41 |
      <f42> rj45, gi1/0/42 |
      <f43> rj45, gi1/0/43 |
      <f44> rj45, gi1/0/44 |
      <f45> rj45, gi1/0/45 |
      <f46> rj45, gi1/0/46 |
      <f47> rj45, gi1/0/47 |
      <f48> rj45, gi1/0/48 |
      <f49> sfp, gi1/1/1 |
      <f50> sfp, gi1/1/1 |
      <f51> sfp+, te1/1/3 |
      <f52> sfp+, te1/1/4 |
      <f53> rj45, console |
      <f54> rj45, mgmt/g0/0 |
      <f55> data-stack-0 |
      <f56> data-stack-1 |
      <f57> pwr-stack-0 |
      <f58> pwr-stack-1
      "];
    coresw02 [
      label="coresw02 |
      Manufacture: Cisco | 
      Part Number: Catalyst WS-C3850-48P |
      <f0> rj45, gi1/0/0 |
      <f1> rj45, gi1/0/1 |
      <f2> rj45, gi1/0/2 |
      <f3> rj45, gi1/0/3 |
      <f4> rj45, gi1/0/4 |
      <f5> rj45, gi1/0/5 |
      <f6> rj45, gi1/0/6 |
      <f7> rj45, gi1/0/7 |
      <f8> rj45, gi1/0/8 |
      <f9> rj45, gi1/0/9 |
      <f10> rj45, gi1/0/10 |
      <f11> rj45, gi1/0/11 |
      <f12> rj45, gi1/0/12 |
      <f13> rj45, gi1/0/13 |
      <f14> rj45, gi1/0/14 |
      <f15> rj45, gi1/0/15 |
      <f16> rj45, gi1/0/16 |
      <f17> rj45, gi1/0/17 |
      <f18> rj45, gi1/0/18 |
      <f19> rj45, gi1/0/19 |
      <f20> rj45, gi1/0/20 |
      <f21> rj45, gi1/0/21 |
      <f22> rj45, gi1/0/22 |
      <f23> rj45, gi1/0/23 |
      <f24> rj45, gi1/0/24 |
      <f25> rj45, gi1/0/25 |
      <f26> rj45, gi1/0/26 |
      <f27> rj45, gi1/0/27 |
      <f28> rj45, gi1/0/28 |
      <f29> rj45, gi1/0/29 |
      <f30> rj45, gi1/0/30 |
      <f31> rj45, gi1/0/31 |
      <f32> rj45, gi1/0/32 |
      <f33> rj45, gi1/0/33 |
      <f34> rj45, gi1/0/34 |
      <f35> rj45, gi1/0/35 |
      <f36> rj45, gi1/0/36 |
      <f37> rj45, gi1/0/37 |
      <f38> rj45, gi1/0/38 |
      <f39> rj45, gi1/0/39 |
      <f40> rj45, gi1/0/40 |
      <f41> rj45, gi1/0/41 |
      <f42> rj45, gi1/0/42 |
      <f43> rj45, gi1/0/43 |
      <f44> rj45, gi1/0/44 |
      <f45> rj45, gi1/0/45 |
      <f46> rj45, gi1/0/46 |
      <f47> rj45, gi1/0/47 |
      <f48> rj45, gi1/0/48 |
      <f49> sfp, gi1/1/1 |
      <f50> sfp, gi1/1/1 |
      <f51> sfp+, te1/1/3 |
      <f52> sfp+, te1/1/4 |
      <f53> rj45, console |
      <f54> rj45, mgmt/g0/0 |
      <f55> data-stack-0 |
      <f56> data-stack-1 |
      <f57> pwr-stack-0 |
      <f58> pwr-stack-1
      "];
    nexus01 [
      label="nexus01 |
      Manufacture: Cisco | 
      Part Number: Nexus C3548P-10G |
      <f0> sfp+, eth1/0 |
      <f1> sfp+, eth1/1 |
      <f2> sfp+, eth1/2 |
      <f3> sfp+, eth1/3 |
      <f4> sfp+, eth1/4 |
      <f5> sfp+, eth1/5 |
      <f6> sfp+, eth1/6 |
      <f7> sfp+, eth1/7 |
      <f8> sfp+, eth1/8 |
      <f9> sfp+, eth1/9 |
      <f10> sfp+, eth1/10 |
      <f11> sfp+, eth1/11 |
      <f12> sfp+, eth1/12 |
      <f13> sfp+, eth1/13 |
      <f14> sfp+, eth1/14 |
      <f15> sfp+, eth1/15 |
      <f16> sfp+, eth1/16 |
      <f17> sfp+, eth1/17 |
      <f18> sfp+, eth1/18 |
      <f19> sfp+, eth1/19 |
      <f20> sfp+, eth1/20 |
      <f21> sfp+, eth1/21 |
      <f22> sfp+, eth1/22 |
      <f23> sfp+, eth1/23 |
      <f24> sfp+, eth1/24 |
      <f25> sfp+, eth1/25 |
      <f26> sfp+, eth1/26 |
      <f27> sfp+, eth1/27 |
      <f28> sfp+, eth1/28 |
      <f29> sfp+, eth1/29 |
      <f30> sfp+, eth1/30 |
      <f31> sfp+, eth1/31 |
      <f32> sfp+, eth1/32 |
      <f33> sfp+, eth1/33 |
      <f34> sfp+, eth1/34 |
      <f35> sfp+, eth1/35 |
      <f36> sfp+, eth1/36 |
      <f37> sfp+, eth1/37 |
      <f38> sfp+, eth1/38 |
      <f39> sfp+, eth1/39 |
      <f40> sfp+, eth1/40 |
      <f41> sfp+, eth1/41 |
      <f42> sfp+, eth1/42 |
      <f43> sfp+, eth1/43 |
      <f44> sfp+, eth1/44 |
      <f45> sfp+, eth1/45 |
      <f46> sfp+, eth1/46 |
      <f47> sfp+, eth1/47 |
      <f48> sfp+, eth1/48 |
      <f49> rj45, console |
      <f50> rj45, mgmt0 |
      <f51> rj45, mgmt1 |
      <f52> usb-a (female), usb
      "];
    nexus02 [
      label="nexus02 |
      Manufacture: Cisco | 
      Part Number: Nexus C3548P-10G |
      <f0> sfp+, eth1/0 |
      <f1> sfp+, eth1/1 |
      <f2> sfp+, eth1/2 |
      <f3> sfp+, eth1/3 |
      <f4> sfp+, eth1/4 |
      <f5> sfp+, eth1/5 |
      <f6> sfp+, eth1/6 |
      <f7> sfp+, eth1/7 |
      <f8> sfp+, eth1/8 |
      <f9> sfp+, eth1/9 |
      <f10> sfp+, eth1/10 |
      <f11> sfp+, eth1/11 |
      <f12> sfp+, eth1/12 |
      <f13> sfp+, eth1/13 |
      <f14> sfp+, eth1/14 |
      <f15> sfp+, eth1/15 |
      <f16> sfp+, eth1/16 |
      <f17> sfp+, eth1/17 |
      <f18> sfp+, eth1/18 |
      <f19> sfp+, eth1/19 |
      <f20> sfp+, eth1/20 |
      <f21> sfp+, eth1/21 |
      <f22> sfp+, eth1/22 |
      <f23> sfp+, eth1/23 |
      <f24> sfp+, eth1/24 |
      <f25> sfp+, eth1/25 |
      <f26> sfp+, eth1/26 |
      <f27> sfp+, eth1/27 |
      <f28> sfp+, eth1/28 |
      <f29> sfp+, eth1/29 |
      <f30> sfp+, eth1/30 |
      <f31> sfp+, eth1/31 |
      <f32> sfp+, eth1/32 |
      <f33> sfp+, eth1/33 |
      <f34> sfp+, eth1/34 |
      <f35> sfp+, eth1/35 |
      <f36> sfp+, eth1/36 |
      <f37> sfp+, eth1/37 |
      <f38> sfp+, eth1/38 |
      <f39> sfp+, eth1/39 |
      <f40> sfp+, eth1/40 |
      <f41> sfp+, eth1/41 |
      <f42> sfp+, eth1/42 |
      <f43> sfp+, eth1/43 |
      <f44> sfp+, eth1/44 |
      <f45> sfp+, eth1/45 |
      <f46> sfp+, eth1/46 |
      <f47> sfp+, eth1/47 |
      <f48> sfp+, eth1/48 |
      <f49> rj45, console |
      <f50> rj45, mgmt0 |
      <f51> rj45, mgmt1 |
      <f52> usb-a (female), usb
      "];
    violentcore [
      label="violentcore |
      Intel | NUC9PRO |
          <f0> eth0/0 |
          <f1> eth0/1
      "];

    nexus01:f0 -> violentcore:f1 [id = 0];
    violentcore:f0 -> nexus01:f1 [id = 0];

    nexus01:f50 -> nexus02:f50 [id=0];
    nexus01:f45 -> nexus02:f45 [id=0];
    nexus01:f46 -> nexus02:f46 [id=0];
}
```
