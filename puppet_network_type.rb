# frozen_string_literal: true

Puppet::Type.newtype(:network_config) do
  desc 'A custom Puppet type for managing basic network configuration.'

  ensurable

  newparam(:name, namevar: true) do
    desc 'The name of the network interface, e.g., eth0.'
    isnamevar
  end

  newproperty(:ipaddress) do
    desc 'The IP address for the interface.'
    validate do |value|
      # Basic validation for IP address format (IPv4)
      unless value =~ Resolv::IPv4::Regex
        raise ArgumentError, "Invalid IP address format: #{value}"
      end
    end
  end

  newproperty(:netmask) do
    desc 'The netmask for the interface.'
    validate do |value|
      # Basic validation for IP address format (IPv4)
      unless value =~ Resolv::IPv4::Regex
        raise ArgumentError, "Invalid netmask format: #{value}"
      end
    end
  end

  newproperty(:gateway) do
    desc 'The default gateway for the interface.'
    validate do |value|
      # Basic validation for IP address format (IPv4)
      unless value =~ Resolv::IPv4::Regex
        raise ArgumentError, "Invalid gateway format: #{value}"
      end
    end
  end

  newproperty(:dns_servers, array_matching: :all) do
    desc 'An array of DNS server addresses.'
    def insync?(is)
      is.sort == should.sort
    end

    validate do |value|
      # Basic validation for IP address format (IPv4)
      unless value =~ Resolv::IPv4::Regex
        raise ArgumentError, "Invalid DNS server address format: #{value}"
      end
    end
  end
end
