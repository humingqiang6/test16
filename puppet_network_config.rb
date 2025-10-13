# Класс Puppet для настройки сети
class network_config {
  # Параметры класса
  $ip_address = $network_config::ip_address,
  $netmask = $network_config::netmask,
  $gateway = $network_config::gateway,
  $dns_servers = $network_config::dns_servers,
) {

  # Ресурс для управления сетевым интерфейсом (пример для eth0)
  # В реальной среде имя интерфейса может отличаться
  file { '/etc/network/interfaces.d/eth0':
    ensure  => file,
    content => template('network_config/interface.erb'),
    require => Package['linux-image-amd64'], # Пример зависимости
    notify  => Exec['restart_networking'],
  }

  # Шаблон для файла конфигурации интерфейса
  # Этот файл должен быть создан в /etc/puppetlabs/code/environments/production/templates/network_config/interface.erb
  # Содержимое шаблона (пример для Debian/Ubuntu):
  # auto eth0
  # iface eth0 inet static
  #     address $ip_address
  #     netmask $netmask
  #     gateway $gateway
  #     dns-nameservers ${join($dns_servers, ' ')}

  # Ресурс для перезапуска службы сети
  exec { 'restart_networking':
    command     => '/sbin/ifdown eth0 && /sbin/ifup eth0',
    refreshonly => true,
  }

  # Ресурс для обновления /etc/resolv.conf
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('network_config/resolv.conf.epp', { 'dns_servers' => $dns_servers }),
    mode    => '0644',
  }
}