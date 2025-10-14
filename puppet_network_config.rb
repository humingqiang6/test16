# frozen_string_literal: true

# Класс для настройки сети с помощью Puppet
class NetworkManager
  # Основной класс ресурса Puppet
  # @param interface [String] имя сетевого интерфейса
  # @param ip [String] IP-адрес для интерфейса
  # @param netmask [String] маска подсети
  # @param gateway [String] шлюз по умолчанию
  def initialize(interface, ip, netmask, gateway)
    @interface = interface
    @ip = ip
    @netmask = netmask
    @gateway = gateway
  end

  # Генерирует Puppet-манифест для настройки интерфейса
  # @return [String] строка с содержимым манифеста
  def generate_manifest
    <<~MANIFEST
      # Манифест для настройки сетевого интерфейса #{@interface}
      # Сгенерировано автоматически

      class network_config_#{@interface.tr('-', '_')} {
        # Управление файлом конфигурации интерфейса
        file { "/etc/network/interfaces.d/ifcfg-#{@interface}":
          ensure  => file,
          owner   => 'root',
          group   => 'root',
          mode    => '0644',
          content => template('network/ifcfg.erb'),
          require => Package['puppet-agent'],
          notify  => Exec['restart_network'],
        }

        # Перезапуск службы сети после изменений
        exec { 'restart_network':
          command     => '/sbin/ifdown #{@interface} && /sbin/ifup #{@interface}',
          refreshonly => true,
        }
      }

      # Параметры для шаблона
      # Эти данные обычно передаются через Hiera или внешние факты
      $interface_name = '#{@interface}';
      $ipaddress = '#{@ip}';
      $netmask = '#{@netmask}';
      $gateway = '#{@gateway}';
    MANIFEST
  end
end

# Пример использования
# network_manager = NetworkManager.new('eth0', '192.168.1.10', '255.255.255.0', '192.168.1.1')
# puts network_manager.generate_manifest