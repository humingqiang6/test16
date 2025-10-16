class puppet {
  # Network configuration parameters
  $network_interface = $facts['networking']['primary']
  $ip_address = $facts['networking']['interfaces'][$network_interface]['ip']
  
  # Example network configuration using Puppet resources
  file { '/etc/network/interfaces':
    ensure  => file,
    content => template('puppet/network/interfaces.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }

  # Example of configuring a network interface
  exec { 'restart-networking':
    command     => '/sbin/ifdown ${network_interface} && /sbin/ifup ${network_interface}',
    refreshonly => true,
  }

  # Package for network tools
  package { 'net-tools':
    ensure => installed,
  }

  # Example of configuring DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => "nameserver 8.8.8.8\nnameserver 8.8.4.4\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}