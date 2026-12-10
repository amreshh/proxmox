locals {
  settings = {
    dev = {
      talos = {
        # renovate: datasource=github-releases depName=siderolabs/talos
        version = "1.14.8"
        # renovate: datasource=github-releases depName=siderolabs/talos
        iso = "local:iso/talos_1.14.8.iso"
        # renovate: datasource=github-releases depName=siderolabs/talos
        image        = "factory.talos.dev/metal-installer/9ed5fecdacb36b5c5427b87d409f1065cfb2df69b0f71c58b868d9d466d8dab3:v1.14.8"
        vm_disk      = "/dev/nvme0n1"
        cluster_name = "dev"
        time_servers = ["10.10.10.1"]
        dns_servers  = ["10.10.10.1/32"]
      }
      # renovate: datasource=docker depName=ghcr.io/siderolabs/kubelet
      kubernetes_version = "1.37.4"
      kubernetes_extra_manifests = [
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_gatewayclasses.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_gateways.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_httproutes.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_referencegrants.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_grpcroutes.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_tlsroutes.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_backendtlspolicies.yaml"
      ]
      # renovate: datasource=docker depName=quay.io/cilium/charts/cilium
      cilium_version = "1.20.5"
      flux_version = {
        # renovate: datasource=helm depName=flux2 registryUrl=https://fluxcd-community.github.io/helm-charts
        version = "2.20.0"
        # renovate: datasource=helm depName=flux2-sync registryUrl=https://fluxcd-community.github.io/helm-charts
        sync_version = "1.16.0"
      }
      controlplanes = {
        controlplane1 = {
          name      = "k8s-controlplane-1"
          vm_id     = 100
          memory    = 8192
          cores     = 2
          disk_size = 50
          mac_addr  = "52:54:00:62:d5:d2"
          ip_addr   = "10.10.10.20"
        }
      }
      workers = {
        worker1 = {
          name      = "k8s-worker-1"
          vm_id     = 101
          memory    = 16384
          cores     = 4
          disk_size = 100
          mac_addr  = "52:54:00:04:51:28"
          ip_addr   = "10.10.10.21"
        }
      }
    }

    prd = {
      talos = {
        # renovate: datasource=github-releases depName=siderolabs/talos
        version = "1.14.8"
        # renovate: datasource=github-releases depName=siderolabs/talos
        iso = "local:iso/talos_1.14.8.iso"
        # renovate: datasource=github-releases depName=siderolabs/talos
        image        = "factory.talos.dev/metal-installer/9ed5fecdacb36b5c5427b87d409f1065cfb2df69b0f71c58b868d9d466d8dab3:v1.14.8"
        vm_disk      = "/dev/nvme0n1"
        cluster_name = "prd"
        time_servers = ["192.168.10.1"]
        dns_servers  = ["192.168.10.1/32"]
      }
      # renovate: datasource=docker depName=ghcr.io/siderolabs/kubelet
      kubernetes_version = "1.37.4"
      kubernetes_extra_manifests = [
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_gatewayclasses.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_gateways.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_httproutes.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_referencegrants.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_grpcroutes.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_tlsroutes.yaml",
        "https://raw.githubusercontent.com/kubernetes-sigs/gateway-api/v1.7.0/config/crd/standard/gateway.networking.k8s.io_backendtlspolicies.yaml"
      ]
      # renovate: datasource=docker depName=quay.io/cilium/charts/cilium
      cilium_version = "1.20.5"
      flux_version = {
        # renovate: datasource=helm depName=flux2 registryUrl=https://fluxcd-community.github.io/helm-charts
        version = "2.20.0"
        # renovate: datasource=helm depName=flux2-sync registryUrl=https://fluxcd-community.github.io/helm-charts
        sync_version = "1.16.0"
      }
      controlplanes = {
        controlplane1 = {
          name      = "k8s-controlplane-1"
          vm_id     = 101
          memory    = 8192
          cores     = 2
          disk_size = 100
          mac_addr  = "02:00:00:00:00:01"
          ip_addr   = "192.168.10.20"
        }
      }
      workers = {
        worker1 = {
          name      = "k8s-worker-1"
          vm_id     = 102
          memory    = 16384
          cores     = 4
          disk_size = 100
          mac_addr  = "02:00:00:00:00:02"
          ip_addr   = "192.168.10.21"
        }
        worker2 = {
          name      = "k8s-worker-2"
          vm_id     = 103
          memory    = 16384
          cores     = 4
          disk_size = 100
          mac_addr  = "02:00:00:00:00:03"
          ip_addr   = "192.168.10.22"
        }
      }
    }
  }

  env = local.settings[terraform.workspace]
}
