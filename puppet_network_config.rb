# Класс Puppet для настройки сети
class network_config {
  # Параметры для настройки интерфейса
  $interface_name = $facts['networking']['primary']
  $ip_address = $facts['networking']['interfaces'][$interface_name]['ip']
  $netmask = $facts['networking']['interfaces'][$interface_name]['netmask']

  # Ресурс для управления сетевым интерфейсом (пример для Linux)
  # Обычно это делается через управление файлами конфигурации, например, /etc/network/interfaces или через NetworkManager.
  # Ниже приведен обобщенный пример для демонстрации.
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "# This file is managed by Puppet
auto ${interface_name}
iface ${interface_name} inet static
    address ${ip_address}
    netmask ${netmask}
",
    # Зависит от операционной системы
    # require => Package['network-manager'],
    # notify  => Service['networking'],
  }

  # Ресурс для управления шлюзом по умолчанию
  # route { 'default':
  #   ensure   => present,
  #   gateway  => $facts['networking']['primary_gateway'],
  #   interface => $interface_name,
  #   # Требует пакет `augeas` и соответствующий lens
  # }

  # Ресурс для управления DNS (пример через /etc/resolv.conf)
  # augeas { 'dns_servers':
  #   context => '/files/etc/resolv.conf',
  #   changes => [
  #     "set nameserver[1] 8.8.8.8",
  #     "set nameserver[2] 8.8.4.4",
  #   ],
  #   # Требует пакет `augeas`
  # }

  # Пример использования параметризованного класса
  # class { 'network_config':
  #   interface_name => 'eth0',
  #   ip_address     => '192.168.1.10',
  #   netmask        => '255.255.255.0',
  # }
}