# Chef Recipe to install curl package
package 'curl' do
  action :install
end

# Optional: Print a message after installation
ruby_block 'print_message' do
  block do
    puts "Curl package has been installed successfully!"
  end
  action :run
end