# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
} {
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-network'],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Restart network service after changes
  exec { 'restart-network':
    command     => '/sbin/service networking restart',
    refreshonly => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
  }

  # Optional: Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    mode    => '0644',
  }
}

# Alternative implementation using network::interface defined type (if using puppetlabs-network module)
define puppet_network_config::interface (
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  Optional[Array[String]] $dns = [],
) {
  # Configure a network interface using the defined type
  network::interface { $name:
    ipaddress => $ipaddress,
    netmask   => $netmask,
    gateway   => $gateway,
    dns       => $dns,
  }
}